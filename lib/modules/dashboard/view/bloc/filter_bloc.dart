import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_event.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';

@Controller()
class FilterBloc extends Bloc<FilterEvent, FilterState> with DiCore, DiMixin {
  FilterBloc() : super(const FilterState()) {
    on<LoadFilterOptions>(_onLoadFilterOptions);
    on<SelectDivisi>(_onSelectDivisi);
    on<SelectProyek>(_onSelectProyek);
    on<SelectJenisKontrak>(_onSelectJenisKontrak);
    on<ClearAllFilters>(_onClearAllFilters);
    on<ClearDivisiFilter>(_onClearDivisiFilter);
    on<ClearProyekFilter>(_onClearProyekFilter);
    on<ClearJenisKontrakFilter>(_onClearJenisKontrakFilter);
    on<LoadProyekByDivisi>(_onLoadProyekByDivisi);
    on<ApplyFilters>(_onApplyFilters);
    on<SearchDivisi>(_onSearchDivisi);
    on<SearchProyek>(_onSearchProyek);
    on<SearchJenisKontrak>(_onSearchJenisKontrak);
  }

  Future<void> _onLoadFilterOptions(
    LoadFilterOptions event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(
      isDivisiLoading: true,
      isJenisKontrakLoading: true,
      clearDivisiError: true,
      clearJenisKontrakError: true,
    ));

    try {
      final divisiResponse = await dashboardDatasource.getDivisiDataset();
      final jenisKontrakResponse =
          await dashboardDatasource.getJenisKontrakDataset();

      emit(state.copyWith(
        divisiList: divisiResponse.data,
        jenisKontrakList: jenisKontrakResponse.data,
        filteredDivisiList: divisiResponse.data,
        filteredJenisKontrakList: jenisKontrakResponse.data,
        isDivisiLoading: false,
        isJenisKontrakLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isDivisiLoading: false,
        isJenisKontrakLoading: false,
        divisiError: 'Gagal memuat data divisi: ${e.toString()}',
        jenisKontrakError: 'Gagal memuat data jenis kontrak: ${e.toString()}',
      ));
    }
  }

  Future<void> _onSelectDivisi(
    SelectDivisi event,
    Emitter<FilterState> emit,
  ) async {
    final selectedDivisi = state.divisiList.firstWhere(
      (divisi) => divisi.divisiKode == event.divisiKode,
    );

    emit(state.copyWith(
      selectedDivisi: selectedDivisi,
      clearSelectedProyek: true,
      proyekList: [],
    ));

    add(LoadProyekByDivisi(event.divisiKode));
  }

  Future<void> _onSelectProyek(
    SelectProyek event,
    Emitter<FilterState> emit,
  ) async {
    final selectedProyek = state.proyekList.firstWhere(
      (proyek) => proyek.nomorProyek == event.proyekKode,
    );

    emit(state.copyWith(selectedProyek: selectedProyek));
  }

  Future<void> _onSelectJenisKontrak(
    SelectJenisKontrak event,
    Emitter<FilterState> emit,
  ) async {
    final selectedJenisKontrak = state.jenisKontrakList.firstWhere(
      (jenisKontrak) => jenisKontrak.kode.toString() == event.jenisKontrakKode,
    );

    emit(state.copyWith(selectedJenisKontrak: selectedJenisKontrak));
  }

  Future<void> _onClearAllFilters(
    ClearAllFilters event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(
      clearSelectedDivisi: true,
      clearSelectedProyek: true,
      clearSelectedJenisKontrak: true,
      proyekList: [],
      isFilterApplied: false,
    ));
  }

  Future<void> _onClearDivisiFilter(
    ClearDivisiFilter event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(
      clearSelectedDivisi: true,
      clearSelectedProyek: true,
      proyekList: [],
    ));
  }

  Future<void> _onClearProyekFilter(
    ClearProyekFilter event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(clearSelectedProyek: true));
  }

  Future<void> _onClearJenisKontrakFilter(
    ClearJenisKontrakFilter event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(clearSelectedJenisKontrak: true));
  }

  Future<void> _onLoadProyekByDivisi(
    LoadProyekByDivisi event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(
      isProyekLoading: true,
      clearProyekError: true,
    ));

    try {
      final response =
          await dashboardDatasource.getProyekDataset(event.divisiKode);
      emit(state.copyWith(
        proyekList: response.data,
        filteredProyekList: response.data,
        isProyekLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isProyekLoading: false,
        proyekError: 'Gagal memuat data proyek: ${e.toString()}',
      ));
    }
  }

  Future<void> _onApplyFilters(
    ApplyFilters event,
    Emitter<FilterState> emit,
  ) async {
    emit(state.copyWith(isFilterApplied: true));
  }

  Future<void> _onSearchDivisi(
    SearchDivisi event,
    Emitter<FilterState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(filteredDivisiList: state.divisiList));
      return;
    }

    try {
      emit(state.copyWith(isDivisiLoading: true));
      final response =
          await dashboardDatasource.getDivisiDataset(search: event.query);
      emit(state.copyWith(
        filteredDivisiList: response.data,
        isDivisiLoading: false,
        clearDivisiError: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isDivisiLoading: false,
        divisiError: 'Gagal mencari divisi: ${e.toString()}',
      ));
    }
  }

  Future<void> _onSearchProyek(
    SearchProyek event,
    Emitter<FilterState> emit,
  ) async {
    if (state.selectedDivisi == null) {
      return; // Can't search proyek without selecting divisi first
    }

    if (event.query.isEmpty) {
      emit(state.copyWith(filteredProyekList: state.proyekList));
      return;
    }

    try {
      emit(state.copyWith(isProyekLoading: true));
      final response = await dashboardDatasource.getProyekDataset(
        state.selectedDivisi!.divisiKode,
        search: event.query,
      );
      emit(state.copyWith(
        filteredProyekList: response.data,
        isProyekLoading: false,
        clearProyekError: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isProyekLoading: false,
        proyekError: 'Gagal mencari proyek: ${e.toString()}',
      ));
    }
  }

  Future<void> _onSearchJenisKontrak(
    SearchJenisKontrak event,
    Emitter<FilterState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(filteredJenisKontrakList: state.jenisKontrakList));
      return;
    }

    try {
      emit(state.copyWith(isJenisKontrakLoading: true));
      final response =
          await dashboardDatasource.getJenisKontrakDataset(search: event.query);
      emit(state.copyWith(
        filteredJenisKontrakList: response.data,
        isJenisKontrakLoading: false,
        clearJenisKontrakError: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isJenisKontrakLoading: false,
        jenisKontrakError: 'Gagal mencari jenis kontrak: ${e.toString()}',
      ));
    }
  }
}
