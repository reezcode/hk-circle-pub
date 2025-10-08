import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/dashboard/data/entity/divisi_response.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_event.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';

class ProjectDivisionFilterBottomSheet extends StatefulWidget {
  final Function({String? divisiKode, String? divisiName}) onApplyFilter;
  final VoidCallback onClearFilter;

  const ProjectDivisionFilterBottomSheet({
    super.key,
    required this.onApplyFilter,
    required this.onClearFilter,
  });

  @override
  State<ProjectDivisionFilterBottomSheet> createState() =>
      _ProjectDivisionFilterBottomSheetState();
}

class _ProjectDivisionFilterBottomSheetState
    extends State<ProjectDivisionFilterBottomSheet> with DiCore, DiMixin {
  final TextEditingController _divisiSearchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load initial filter options through BLoC
    filterBloc.add(LoadFilterOptions());
    _setupSearchListeners();
  }

  @override
  void dispose() {
    _divisiSearchController.dispose();
    super.dispose();
  }

  void _setupSearchListeners() {
    // Add listener to search controller to trigger UI rebuilds
    _divisiSearchController.addListener(() => setState(() {}));
  }

  void _onDivisiSelected(DivisiModel divisi) {
    filterBloc.add(SelectDivisi(
      divisiKode: divisi.divisiKode,
      divisiName: divisi.divisiName,
    ));
  }

  void _applyFilters(FilterState state) {
    widget.onApplyFilter(
      divisiKode: state.selectedDivisiKode,
      divisiName: state.selectedDivisiName,
    );
    Navigator.pop(context);
  }

  void _clearFilters() {
    filterBloc.add(ClearAllFilters());
    _divisiSearchController.clear();
    // Reset search results
    filterBloc.add(SearchDivisi(''));
    widget.onClearFilter();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      bloc: filterBloc,
      builder: (context, state) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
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
                'Filter Proyek',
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
                    'Hapus',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Divisi',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: context.rsF(mobile: 16),
          ),
        ),
        SizedBox(height: context.rsH(mobile: 4)),
        Text(
          'Pilih divisi untuk memfilter data proyek',
          style: AppTextStyles.small.copyWith(
            color: AppColors.textSecondary,
            fontSize: context.rsF(mobile: 12),
          ),
        ),
        SizedBox(height: context.rsH(mobile: 12)),
        GestureDetector(
          onTap: () => _showDivisiSelectionBottomSheet(state),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.rsP(mobile: 16),
              vertical: context.rsP(mobile: 14),
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.disabled.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Remix.building_line,
                  color: AppColors.textSecondary,
                  size: context.rsF(mobile: 20),
                ),
                SizedBox(width: context.rsW(mobile: 12)),
                Expanded(
                  child: state.isDivisiLoading
                      ? SizedBox(
                          height: context.rsH(mobile: 16),
                          child: LinearProgressIndicator(
                            backgroundColor:
                                AppColors.disabled.withValues(alpha: 0.2),
                            valueColor:
                                AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        )
                      : Text(
                          state.selectedDivisiName ?? 'Pilih Divisi',
                          style: AppTextStyles.body.copyWith(
                            color: state.selectedDivisiName != null
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                            fontSize: context.rsF(mobile: 14),
                          ),
                        ),
                ),
                Icon(
                  Remix.arrow_down_s_line,
                  color: AppColors.textSecondary,
                  size: context.rsF(mobile: 20),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showDivisiSelectionBottomSheet(FilterState initialState) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocBuilder<FilterBloc, FilterState>(
        bloc: filterBloc,
        builder: (context, state) {
          // Show filtered list if we're actively searching (search controller has text)
          // Otherwise show original list
          final isSearching = _divisiSearchController.text.isNotEmpty;
          final itemsToShow =
              isSearching ? state.filteredDivisiList : state.divisiList;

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
                Container(
                  padding: EdgeInsets.all(context.rsP(mobile: 16)),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.disabled.withValues(alpha: 0.1),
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
                      Text(
                        'Pilih Divisi',
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: context.rsH(mobile: 16)),
                      TextField(
                        controller: _divisiSearchController,
                        onChanged: (query) =>
                            filterBloc.add(SearchDivisi(query)),
                        decoration: InputDecoration(
                          hintText: 'Cari divisi...',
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
                Expanded(
                  child: state.isDivisiLoading
                      ? const Center(child: CircularProgressIndicator())
                      : itemsToShow.isEmpty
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
                                    'Tidak ada divisi ditemukan',
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.textSecondary,
                                      fontSize: context.rsF(mobile: 14),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: context.rsP(mobile: 16),
                              ),
                              itemCount: itemsToShow.length,
                              itemBuilder: (context, index) {
                                final divisi = itemsToShow[index];
                                return _buildDivisiItem(divisi, state);
                              },
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDivisiItem(DivisiModel divisi, FilterState state) {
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
            divisi.divisiKode.substring(0, 2).toUpperCase(),
            style: AppTextStyles.small.copyWith(
              color: isSelected ? Colors.white : AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      title: Text(
        divisi.divisiName,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        divisi.divisiKode,
        style: AppTextStyles.small.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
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
        onPressed: () => _applyFilters(state),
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
}
