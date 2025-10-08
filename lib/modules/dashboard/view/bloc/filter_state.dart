import 'package:equatable/equatable.dart';
import 'package:hk_circle/modules/dashboard/data/entity/divisi_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/jenis_kontrak_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/proyek_response.dart';

class FilterState extends Equatable {
  // Data lists
  final List<DivisiModel> divisiList;
  final List<ProyekModel> proyekList;
  final List<JenisKontrakModel> jenisKontrakList;

  // Filtered lists for search
  final List<DivisiModel> filteredDivisiList;
  final List<ProyekModel> filteredProyekList;
  final List<JenisKontrakModel> filteredJenisKontrakList;

  // Loading states
  final bool isDivisiLoading;
  final bool isProyekLoading;
  final bool isJenisKontrakLoading;

  // Selected values
  final DivisiModel? selectedDivisi;
  final ProyekModel? selectedProyek;
  final JenisKontrakModel? selectedJenisKontrak;

  // Error states
  final String? divisiError;
  final String? proyekError;
  final String? jenisKontrakError;

  // Filter applied flag
  final bool isFilterApplied;

  const FilterState({
    this.divisiList = const [],
    this.proyekList = const [],
    this.jenisKontrakList = const [],
    this.filteredDivisiList = const [],
    this.filteredProyekList = const [],
    this.filteredJenisKontrakList = const [],
    this.isDivisiLoading = false,
    this.isProyekLoading = false,
    this.isJenisKontrakLoading = false,
    this.selectedDivisi,
    this.selectedProyek,
    this.selectedJenisKontrak,
    this.divisiError,
    this.proyekError,
    this.jenisKontrakError,
    this.isFilterApplied = false,
  });

  FilterState copyWith({
    List<DivisiModel>? divisiList,
    List<ProyekModel>? proyekList,
    List<JenisKontrakModel>? jenisKontrakList,
    List<DivisiModel>? filteredDivisiList,
    List<ProyekModel>? filteredProyekList,
    List<JenisKontrakModel>? filteredJenisKontrakList,
    bool? isDivisiLoading,
    bool? isProyekLoading,
    bool? isJenisKontrakLoading,
    DivisiModel? selectedDivisi,
    ProyekModel? selectedProyek,
    JenisKontrakModel? selectedJenisKontrak,
    String? divisiError,
    String? proyekError,
    String? jenisKontrakError,
    bool? isFilterApplied,
    bool clearSelectedDivisi = false,
    bool clearSelectedProyek = false,
    bool clearSelectedJenisKontrak = false,
    bool clearDivisiError = false,
    bool clearProyekError = false,
    bool clearJenisKontrakError = false,
  }) {
    return FilterState(
      divisiList: divisiList ?? this.divisiList,
      proyekList: proyekList ?? this.proyekList,
      jenisKontrakList: jenisKontrakList ?? this.jenisKontrakList,
      filteredDivisiList: filteredDivisiList ?? this.filteredDivisiList,
      filteredProyekList: filteredProyekList ?? this.filteredProyekList,
      filteredJenisKontrakList:
          filteredJenisKontrakList ?? this.filteredJenisKontrakList,
      isDivisiLoading: isDivisiLoading ?? this.isDivisiLoading,
      isProyekLoading: isProyekLoading ?? this.isProyekLoading,
      isJenisKontrakLoading:
          isJenisKontrakLoading ?? this.isJenisKontrakLoading,
      selectedDivisi:
          clearSelectedDivisi ? null : (selectedDivisi ?? this.selectedDivisi),
      selectedProyek:
          clearSelectedProyek ? null : (selectedProyek ?? this.selectedProyek),
      selectedJenisKontrak: clearSelectedJenisKontrak
          ? null
          : (selectedJenisKontrak ?? this.selectedJenisKontrak),
      divisiError: clearDivisiError ? null : (divisiError ?? this.divisiError),
      proyekError: clearProyekError ? null : (proyekError ?? this.proyekError),
      jenisKontrakError: clearJenisKontrakError
          ? null
          : (jenisKontrakError ?? this.jenisKontrakError),
      isFilterApplied: isFilterApplied ?? this.isFilterApplied,
    );
  }

  // Getters for easy access to filter values
  String? get selectedDivisiKode => selectedDivisi?.divisiKode;
  String? get selectedDivisiName => selectedDivisi?.divisiName;
  String? get selectedProyekKode => selectedProyek?.nomorProyek;
  String? get selectedProyekName => selectedProyek?.proyek;
  String? get selectedJenisKontrakKode => selectedJenisKontrak?.kode.toString();
  String? get selectedJenisKontrakName => selectedJenisKontrak?.label;

  // Check if any filter is active
  bool get hasActiveFilters =>
      selectedDivisi != null ||
      selectedProyek != null ||
      selectedJenisKontrak != null;

  // Check if loading any data
  bool get isLoading =>
      isDivisiLoading || isProyekLoading || isJenisKontrakLoading;

  // Check if has any errors
  bool get hasErrors =>
      divisiError != null || proyekError != null || jenisKontrakError != null;

  @override
  String toString() {
    return 'FilterState('
        'divisiCount: ${divisiList.length}, '
        'proyekCount: ${proyekList.length}, '
        'jenisKontrakCount: ${jenisKontrakList.length}, '
        'selectedDivisi: ${selectedDivisi?.divisiName}, '
        'selectedProyek: ${selectedProyek?.proyek}, '
        'selectedJenisKontrak: ${selectedJenisKontrak?.label}, '
        'hasActiveFilters: $hasActiveFilters, '
        'isLoading: $isLoading, '
        'isFilterApplied: $isFilterApplied'
        ')';
  }

  @override
  List<Object?> get props => [
        divisiList,
        proyekList,
        jenisKontrakList,
        filteredDivisiList,
        filteredProyekList,
        filteredJenisKontrakList,
        isDivisiLoading,
        isProyekLoading,
        isJenisKontrakLoading,
        selectedDivisi,
        selectedProyek,
        selectedJenisKontrak,
        divisiError,
        proyekError,
        jenisKontrakError,
        isFilterApplied,
      ];
}
