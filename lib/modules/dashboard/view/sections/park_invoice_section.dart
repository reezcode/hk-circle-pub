import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/search_filter_bar.dart';
import 'package:hk_circle/design/components/skeleton_warp.dart';
import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';
import 'package:hk_circle/modules/dashboard/view/components/filter_tabs.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_card.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_filter_bottom_sheet.dart';
import 'package:hk_circle/modules/dashboard/view/components/main_tabs.dart';
import 'package:hk_circle/modules/dashboard/view/components/stats_cards_section.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';

class ParkInvoiceSection extends StatefulWidget {
  const ParkInvoiceSection({super.key});

  @override
  State<ParkInvoiceSection> createState() => _ParkInvoiceSectionState();
}

class _ParkInvoiceSectionState extends State<ParkInvoiceSection>
    with DiCore, DiMixin, TickerProviderStateMixin {
  int selectedFilterIndex = 0;
  int selectedTabIndex = 1;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  int _currentPage = 1;
  bool _isLoadingMore = false;
  String? _searchQuery;
  final List<String> mainTabs = ['Kantor Pusat', 'BUJK', 'BUJT'];
  final List<String> filterTabs = [
    'Semua',
    'Menunggu Verifikasi',
  ];
  final List<String> statusValues = [
    "ALL",
    "WAITING_VERIFY",
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScrollListener);
    _loadInitialData();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollListener);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    dashboardBloc.add(DashboardGetParkInvoiceSummary('bujk'));

    _loadParkInvoiceList(isRefresh: true);
  }

  void _loadParkInvoiceList({bool isRefresh = false, bool isLoadMore = false}) {
    final type = mainTabs[selectedTabIndex].toLowerCase().replaceAll(' ', '-');

    if (isRefresh) {
      _currentPage = 1;
    } else if (isLoadMore) {
      _currentPage++;
    }

    final filterState = filterBloc.state;

    final request = ParkInvoiceListRequest(
      page: _currentPage,
      limit: 50,
      search: _searchQuery,
      status: statusValues[selectedFilterIndex],
      divisiKode: filterState.selectedDivisiKode,
      nomorProyek: filterState.selectedProyekKode,
      jenisKontrak: filterState.selectedJenisKontrakKode,
    );

    dashboardBloc.add(
        DashboardGetParkInvoiceList(type, request, isLoadMore: isLoadMore));
  }

  void _onScrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (!_isLoadingMore) {
        final state = dashboardBloc.state;
        if (state.parkInvoiceList?.hasMoreData == true) {
          setState(() => _isLoadingMore = true);
          _loadParkInvoiceList(isLoadMore: true);
        }
      }
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query.isEmpty ? null : query;
    });
    _loadParkInvoiceList(isRefresh: true);
  }

  void _onFilterPressed() {
    _showFilterBottomSheet();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => InvoiceFilterBottomSheet(
        title: 'Filter Park Invoice',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DashboardBloc, DashboardState>(
          bloc: dashboardBloc,
          listener: (context, state) {
            if (_isLoadingMore && state.parkInvoiceList != null) {
              setState(() => _isLoadingMore = false);
            }
          },
        ),
        BlocListener<FilterBloc, FilterState>(
          bloc: filterBloc,
          listenWhen: (previous, current) =>
              previous.selectedDivisiKode != current.selectedDivisiKode ||
              previous.selectedProyekKode != current.selectedProyekKode ||
              previous.selectedJenisKontrakKode !=
                  current.selectedJenisKontrakKode,
          listener: (context, filterState) {
            _loadParkInvoiceList(isRefresh: true);
          },
        ),
      ],
      child: BlocBuilder<DashboardBloc, DashboardState>(
        bloc: dashboardBloc,
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              _loadParkInvoiceList(isRefresh: true);
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.all(context.rsP(mobile: 16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.rsP(mobile: 16),
                children: [
                  MainTabs(
                    selectedIndex: selectedTabIndex,
                    tabs: mainTabs,
                    onTabChanged: (index) {
                      setState(() => selectedTabIndex = index);
                      final type =
                          mainTabs[index].toLowerCase().replaceAll(' ', '-');
                      dashboardBloc.add(DashboardGetParkInvoiceSummary(type));
                      _loadParkInvoiceList(isRefresh: true);
                    },
                  ),
                  _buildStatsSection(state),
                  BlocBuilder<FilterBloc, FilterState>(
                    bloc: filterBloc,
                    builder: (context, filterState) {
                      return SearchFilterBar(
                        controller: _searchController,
                        onSearchChanged: _onSearchChanged,
                        onFilterPressed: _onFilterPressed,
                        hasActiveFilters: filterState.hasActiveFilters,
                      );
                    },
                  ),
                  FilterTabs(
                    tabs: filterTabs,
                    selectedIndex: selectedFilterIndex,
                    onTabChanged: (index) {
                      setState(() => selectedFilterIndex = index);
                      _loadParkInvoiceList(isRefresh: true);
                    },
                  ),
                  _buildInvoiceList(state),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsSection(DashboardState state) {
    return SkeletonWarp(
      errorWhen: state is DashboardError,
      isLoading: state.parkInvoiceSummary == null,
      errorMessage: (state is DashboardError) ? state.error : '',
      onRetry: () {
        final type = selectedTabIndex == 0 ? 'bujk' : 'bujt';
        dashboardBloc.add(DashboardGetParkInvoiceSummary(type));
      },
      child: StatsCardsSection(
        type: "Park",
        totalCount: state.parkInvoiceSummary?.totalCount ?? '0',
        inProgressCount: state.parkInvoiceSummary?.inProgressCount ?? '0',
        completedCount: state.parkInvoiceSummary?.completedCount ?? '0',
      ),
    );
  }

  Widget _buildInvoiceList(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        emptyWhen: state.parkInvoiceList != null &&
            (state.parkInvoiceList?.data.isEmpty ?? true) &&
            state is! DashboardError,
        isLoading: state.parkInvoiceList == null,
        errorMessage:
            (state is DashboardError) ? state.error : 'Tidak ada data invoice',
        onRetry: () {
          _loadParkInvoiceList(isRefresh: true);
        },
        child: _buildInvoiceCard(
            state.parkInvoiceList ?? ParkInvoiceListUiModel.skeleton()));
  }

  Widget _buildInvoiceCard(ParkInvoiceListUiModel parkInvoiceList) {
    return Column(
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: parkInvoiceList.data.length,
          separatorBuilder: (context, index) =>
              SizedBox(height: context.rsH(mobile: 16)),
          itemBuilder: (context, index) {
            final invoice = parkInvoiceList.data[index];
            return InvoiceCard(
              docType: 'park',
              contractType: invoice.jenisKontrak,
              division: invoice.namaDivisi,
              invType:
                  mainTabs[selectedTabIndex].toLowerCase().replaceAll(' ', '-'),
              companyName: invoice.namaPerusahaan,
              amount: invoice.nilai,
              bapNumber: invoice.noBap,
              project: invoice.projectName,
              milestones: invoice.milestones,
              canVerify: invoice.canVerify,
              status: invoice.canVerify ? 'pending' : 'completed',
              projectId: invoice.id.toString(),
            );
          },
        ),
        if (_isLoadingMore) ...[
          SizedBox(height: context.rsH(mobile: 16)),
          const Center(
            child: CircularProgressIndicator(),
          ),
          SizedBox(height: context.rsH(mobile: 16)),
        ],
      ],
    );
  }
}
