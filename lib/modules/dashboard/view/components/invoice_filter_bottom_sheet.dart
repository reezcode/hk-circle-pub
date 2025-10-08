import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/dashboard/data/entity/divisi_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/jenis_kontrak_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/proyek_response.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_event.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';

class InvoiceFilterBottomSheet extends StatefulWidget {
  final String? initialDivisi;
  final String? initialProyek;
  final String? initialJenisKontrak;
  final String title;

  const InvoiceFilterBottomSheet({
    super.key,
    this.initialDivisi,
    this.initialProyek,
    this.initialJenisKontrak,
    required this.title,
  });

  @override
  State<InvoiceFilterBottomSheet> createState() =>
      _InvoiceFilterBottomSheetState();
}

class _InvoiceFilterBottomSheetState extends State<InvoiceFilterBottomSheet>
    with DiCore, DiMixin {
  final TextEditingController _divisiSearchController = TextEditingController();
  final TextEditingController _proyekSearchController = TextEditingController();
  final TextEditingController _jenisKontrakSearchController =
      TextEditingController();

  @override
  void initState() {
    filterBloc.add(LoadFilterOptions());

    // Add listeners to search controllers to trigger UI rebuilds
    _divisiSearchController.addListener(() => setState(() {}));
    _proyekSearchController.addListener(() => setState(() {}));
    _jenisKontrakSearchController.addListener(() => setState(() {}));

    super.initState();
  }

  @override
  void dispose() {
    _divisiSearchController.dispose();
    _proyekSearchController.dispose();
    _jenisKontrakSearchController.dispose();
    super.dispose();
  }

  void _onDivisiSelected(DivisiModel divisi) {
    filterBloc.add(SelectDivisi(
      divisiKode: divisi.divisiKode,
      divisiName: divisi.divisiName,
    ));
    _proyekSearchController.clear();
    // Clear search result when divisi changes
    filterBloc.add(SearchProyek(''));
  }

  void _onProyekSelected(ProyekModel proyek) {
    filterBloc.add(SelectProyek(
      proyekKode: proyek.nomorProyek,
      proyekName: proyek.proyek,
    ));
  }

  void _onJenisKontrakSelected(JenisKontrakModel jenisKontrak) {
    filterBloc.add(SelectJenisKontrak(
      jenisKontrakKode: jenisKontrak.kode.toString(),
      jenisKontrakName: jenisKontrak.label,
    ));
  }

  void _clearFilters() {
    filterBloc.add(ClearAllFilters());
    _divisiSearchController.clear();
    _proyekSearchController.clear();
    _jenisKontrakSearchController.clear();

    // Reset search results
    filterBloc.add(SearchDivisi(''));
    filterBloc.add(SearchProyek(''));
    filterBloc.add(SearchJenisKontrak(''));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      bloc: filterBloc,
      builder: (context, state) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              _buildHeader(state),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(context.rsP(mobile: 16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDivisiSection(state),
                      SizedBox(height: context.rsH(mobile: 24)),
                      _buildProyekSection(state),
                      SizedBox(height: context.rsH(mobile: 24)),
                      _buildJenisKontrakSection(state),
                      SizedBox(height: context.rsH(mobile: 32)),
                    ],
                  ),
                ),
              ),
              _buildActionButtons(state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(FilterState state) {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: context.rsW(mobile: 40),
            height: context.rsH(mobile: 4),
            decoration: BoxDecoration(
              color: AppColors.disabled,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: context.rsH(mobile: 16)),
          Row(
            children: [
              Icon(
                Remix.filter_2_fill,
                color: AppColors.primary,
                size: context.rsF(mobile: 24),
              ),
              SizedBox(width: context.rsW(mobile: 12)),
              Text(
                widget.title,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: context.rsF(mobile: 18),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (state.hasActiveFilters)
                TextButton.icon(
                  onPressed: _clearFilters,
                  icon: Icon(
                    Remix.close_circle_line,
                    color: AppColors.error,
                    size: context.rsF(mobile: 16),
                  ),
                  label: Text(
                    'Reset Filter',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w600,
                      fontSize: context.rsF(mobile: 14),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivisiSection(FilterState state) {
    // Show filtered list if we're actively searching (search controller has text)
    // Otherwise show original list
    final isSearching = _divisiSearchController.text.isNotEmpty;
    final itemsToShow =
        isSearching ? state.filteredDivisiList : state.divisiList;

    return _buildFilterSection<DivisiModel>(
      title: 'Divisi',
      subtitle: 'Pilih divisi untuk memfilter data',
      isLoading: state.isDivisiLoading,
      searchController: _divisiSearchController,
      selectedText: state.selectedDivisiName,
      items: itemsToShow,
      itemBuilder: (divisi) => _buildDivisiItem(divisi),
      emptyText: 'Tidak ada divisi ditemukan',
      onSearchChanged: (query) => filterBloc.add(SearchDivisi(query)),
      getItems: (state) {
        final isSearching = _divisiSearchController.text.isNotEmpty;
        return isSearching ? state.filteredDivisiList : state.divisiList;
      },
    );
  }

  Widget _buildProyekSection(FilterState state) {
    final isDisabled = state.selectedDivisi == null;

    // Show filtered list if we're actively searching (search controller has text)
    // Otherwise show original list
    final isSearching = _proyekSearchController.text.isNotEmpty;
    final itemsToShow =
        isSearching ? state.filteredProyekList : state.proyekList;

    return _buildFilterSection<ProyekModel>(
      title: 'Proyek',
      subtitle: isDisabled
          ? 'Pilih divisi terlebih dahulu'
          : 'Pilih proyek berdasarkan divisi yang dipilih',
      isLoading: state.isProyekLoading,
      isDisabled: isDisabled,
      searchController: _proyekSearchController,
      selectedText: state.selectedProyekName,
      items: itemsToShow,
      itemBuilder: (proyek) => _buildProyekItem(proyek),
      emptyText: isDisabled
          ? 'Pilih divisi terlebih dahulu untuk melihat proyek'
          : 'Tidak ada proyek ditemukan',
      onSearchChanged: (query) => filterBloc.add(SearchProyek(query)),
      getItems: (state) {
        final isSearching = _proyekSearchController.text.isNotEmpty;
        return isSearching ? state.filteredProyekList : state.proyekList;
      },
    );
  }

  Widget _buildJenisKontrakSection(FilterState state) {
    // Show filtered list if we're actively searching (search controller has text)
    // Otherwise show original list
    final isSearching = _jenisKontrakSearchController.text.isNotEmpty;
    final itemsToShow =
        isSearching ? state.filteredJenisKontrakList : state.jenisKontrakList;

    return _buildFilterSection<JenisKontrakModel>(
      title: 'Jenis Kontrak',
      subtitle: 'Pilih jenis kontrak',
      isLoading: state.isJenisKontrakLoading,
      searchController: _jenisKontrakSearchController,
      selectedText: state.selectedJenisKontrakName,
      items: itemsToShow,
      itemBuilder: (jenisKontrak) => _buildJenisKontrakItem(jenisKontrak),
      emptyText: 'Tidak ada jenis kontrak ditemukan',
      onSearchChanged: (query) => filterBloc.add(SearchJenisKontrak(query)),
      getItems: (state) {
        final isSearching = _jenisKontrakSearchController.text.isNotEmpty;
        return isSearching
            ? state.filteredJenisKontrakList
            : state.jenisKontrakList;
      },
    );
  }

  Widget _buildFilterSection<T>({
    required String title,
    required String subtitle,
    required bool isLoading,
    bool isDisabled = false,
    required TextEditingController searchController,
    required String? selectedText,
    required List<T> items,
    required Widget Function(T) itemBuilder,
    required String emptyText,
    required Function(String) onSearchChanged,
    required List<T> Function(FilterState) getItems,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: AppTextStyles.body.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: context.rsF(mobile: 16),
              ),
            ),
            if (selectedText != null) ...[
              SizedBox(width: context.rsW(mobile: 8)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.rsP(mobile: 8),
                  vertical: context.rsP(mobile: 2),
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '1 terpilih',
                  style: AppTextStyles.xSmall.copyWith(
                    color: AppColors.primary,
                    fontSize: context.rsF(mobile: 10),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: context.rsH(mobile: 4)),
        Text(
          subtitle,
          style: AppTextStyles.small.copyWith(
            color: isDisabled ? AppColors.disabled : AppColors.textSecondary,
            fontSize: context.rsF(mobile: 12),
          ),
        ),
        SizedBox(height: context.rsH(mobile: 12)),
        GestureDetector(
          onTap: isDisabled
              ? null
              : () => _showSelectionBottomSheet<T>(
                    title: 'Pilih $title',
                    searchController: searchController,
                    getItems: getItems,
                    itemBuilder: itemBuilder,
                    emptyText: emptyText,
                    onSearchChanged: onSearchChanged,
                  ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: context.rsP(mobile: 16),
              vertical: context.rsP(mobile: 16),
            ),
            decoration: BoxDecoration(
              color: isDisabled
                  ? AppColors.disabled.withValues(alpha: 0.1)
                  : AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDisabled
                    ? AppColors.disabled.withValues(alpha: 0.3)
                    : selectedText != null
                        ? AppColors.primary.withValues(alpha: 0.5)
                        : AppColors.disabled.withValues(alpha: 0.3),
                width: selectedText != null ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                if (selectedText != null) ...[
                  Icon(
                    Remix.check_line,
                    color: AppColors.primary,
                    size: context.rsF(mobile: 18),
                  ),
                  SizedBox(width: context.rsW(mobile: 8)),
                ],
                Expanded(
                  child: Text(
                    selectedText ?? 'Pilih $title',
                    style: AppTextStyles.body.copyWith(
                      color: isDisabled
                          ? AppColors.disabled
                          : selectedText != null
                              ? AppColors.textPrimary
                              : AppColors.textSecondary,
                      fontSize: context.rsF(mobile: 14),
                      fontWeight: selectedText != null
                          ? FontWeight.w500
                          : FontWeight.w400,
                    ),
                  ),
                ),
                Icon(
                  Remix.arrow_down_s_line,
                  color:
                      isDisabled ? AppColors.disabled : AppColors.textSecondary,
                  size: context.rsF(mobile: 20),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDivisiItem(DivisiModel divisi) {
    final state = filterBloc.state;
    final isSelected = state.selectedDivisiKode == divisi.divisiKode;
    return ListTile(
      leading: Container(
        width: context.rsW(mobile: 40),
        height: context.rsH(mobile: 40),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            divisi.divisiKode,
            style: AppTextStyles.small.copyWith(
              color: isSelected ? Colors.white : AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: context.rsF(mobile: 12),
            ),
          ),
        ),
      ),
      title: Text(
        divisi.divisiName,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontSize: context.rsF(mobile: 14),
        ),
      ),
      subtitle: divisi.divisiAlamat.isNotEmpty
          ? Text(
              divisi.divisiAlamat,
              style: AppTextStyles.small.copyWith(
                color: AppColors.textSecondary,
                fontSize: context.rsF(mobile: 12),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: isSelected
          ? Icon(
              Remix.check_line,
              color: AppColors.primary,
              size: context.rsF(mobile: 20),
            )
          : null,
      onTap: () {
        _onDivisiSelected(divisi);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildProyekItem(ProyekModel proyek) {
    final state = filterBloc.state;
    final isSelected = state.selectedProyekKode == proyek.nomorProyek;
    return ListTile(
      leading: Container(
        width: context.rsW(mobile: 40),
        height: context.rsH(mobile: 40),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.info
              : AppColors.info.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            proyek.nomorProyek.length > 4
                ? proyek.nomorProyek.substring(0, 4)
                : proyek.nomorProyek,
            style: AppTextStyles.small.copyWith(
              color: isSelected ? Colors.white : AppColors.info,
              fontWeight: FontWeight.w600,
              fontSize: context.rsF(mobile: 10),
            ),
          ),
        ),
      ),
      title: Text(
        proyek.proyek,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontSize: context.rsF(mobile: 14),
        ),
      ),
      subtitle: Text(
        'Nomor: ${proyek.nomorProyek}',
        style: AppTextStyles.small.copyWith(
          color: AppColors.textSecondary,
          fontSize: context.rsF(mobile: 12),
        ),
      ),
      trailing: isSelected
          ? Icon(
              Remix.check_line,
              color: AppColors.info,
              size: context.rsF(mobile: 20),
            )
          : null,
      onTap: () {
        _onProyekSelected(proyek);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildJenisKontrakItem(JenisKontrakModel jenisKontrak) {
    final state = filterBloc.state;
    final isSelected =
        state.selectedJenisKontrakKode == jenisKontrak.kode.toString();
    return ListTile(
      leading: Container(
        width: context.rsW(mobile: 40),
        height: context.rsH(mobile: 40),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.success
              : AppColors.success.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            jenisKontrak.kode.toString(),
            style: AppTextStyles.body.copyWith(
              color: isSelected ? Colors.white : AppColors.success,
              fontWeight: FontWeight.w600,
              fontSize: context.rsF(mobile: 14),
            ),
          ),
        ),
      ),
      title: Text(
        jenisKontrak.label,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontSize: context.rsF(mobile: 14),
        ),
      ),
      trailing: isSelected
          ? Icon(
              Remix.check_line,
              color: AppColors.success,
              size: context.rsF(mobile: 20),
            )
          : null,
      onTap: () {
        _onJenisKontrakSelected(jenisKontrak);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildActionButtons(FilterState state) {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton(
        // onPressed: () => _applyFilters(state),
        onPressed: () => Navigator.pop(context, state),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: context.rsP(mobile: 16)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Icon(
              Remix.save_2_fill,
              color: Colors.white,
              size: context.rsF(mobile: 20),
            ),
            Text(
              'Terapkan Filter',
              style: AppTextStyles.button.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: context.rsF(mobile: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSelectionBottomSheet<T>({
    required String title,
    required TextEditingController searchController,
    required List<T> Function(FilterState) getItems,
    required Widget Function(T) itemBuilder,
    required String emptyText,
    required Function(String) onSearchChanged,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocBuilder<FilterBloc, FilterState>(
        bloc: filterBloc,
        builder: (context, state) {
          final items = getItems(state);
          final isLoading = title.contains('Divisi')
              ? state.isDivisiLoading
              : title.contains('Proyek')
                  ? state.isProyekLoading
                  : state.isJenisKontrakLoading;

          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(context.rsP(mobile: 16)),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.disabled.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: context.rsW(mobile: 40),
                        height: context.rsH(mobile: 4),
                        decoration: BoxDecoration(
                          color: AppColors.disabled,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      SizedBox(height: context.rsH(mobile: 16)),
                      Row(
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: context.rsF(mobile: 16),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Row(
                              spacing: 8,
                              children: [
                                Text(
                                  'Tutup',
                                  style: AppTextStyles.body.copyWith(
                                    color: AppColors.textSecondary,
                                    fontSize: context.rsF(mobile: 14),
                                  ),
                                ),
                                Icon(
                                  Remix.close_circle_line,
                                  color: AppColors.textSecondary,
                                  size: context.rsF(mobile: 16),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: context.rsH(mobile: 12)),
                      // Search field
                      TextField(
                        controller: searchController,
                        onChanged: onSearchChanged,
                        decoration: InputDecoration(
                          hintText: 'Cari $title...',
                          prefixIcon: Icon(
                            Remix.search_line,
                            color: AppColors.textSecondary,
                            size: context.rsF(mobile: 20),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: AppColors.disabled.withValues(alpha: 0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: AppColors.disabled.withValues(alpha: 0.3),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                            ),
                          ),
                          filled: true,
                          fillColor: AppColors.background,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: context.rsP(mobile: 16),
                            vertical: context.rsP(mobile: 12),
                          ),
                        ),
                        style: AppTextStyles.body.copyWith(
                          fontSize: context.rsF(mobile: 14),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : items.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Remix.inbox_line,
                                    color: AppColors.disabled,
                                    size: context.rsF(mobile: 48),
                                  ),
                                  SizedBox(height: context.rsH(mobile: 16)),
                                  Text(
                                    emptyText,
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.textSecondary,
                                      fontSize: context.rsF(mobile: 14),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            )
                          : ListView.separated(
                              padding: EdgeInsets.symmetric(
                                vertical: context.rsP(mobile: 8),
                              ),
                              itemCount: items.length,
                              separatorBuilder: (context, index) => Divider(
                                color:
                                    AppColors.disabled.withValues(alpha: 0.1),
                                height: 1,
                              ),
                              itemBuilder: (context, index) =>
                                  itemBuilder(items[index]),
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
