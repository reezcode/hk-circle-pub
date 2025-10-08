import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/search_filter_bar.dart';
import 'package:hk_circle/design/components/skeleton_warp.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';
import 'package:hk_circle/modules/dashboard/view/components/filter_tabs.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_card.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_filter_bottom_sheet.dart';
import 'package:hk_circle/modules/dashboard/view/components/stats_cards_section.dart';
import 'package:hk_circle/modules/dashboard/view/models/post_invoice_list_ui_model.dart';

class PostInvoiceSection extends StatefulWidget {
  const PostInvoiceSection({super.key});

  @override
  State<PostInvoiceSection> createState() => _PostInvoiceSectionState();
}

class _PostInvoiceSectionState extends State<PostInvoiceSection>
    with DiCore, DiMixin, TickerProviderStateMixin {
  int selectedFilterIndex = 0;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  int _currentPage = 1;
  bool _isLoadingMore = false;
  String? _searchQuery;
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
    dashboardBloc.add(DashboardGetPostInvoiceSummary());
    _loadPostInvoiceList(isRefresh: true);
  }

  void _loadPostInvoiceList({bool isRefresh = false, bool isLoadMore = false}) {
    if (isRefresh) {
      _currentPage = 1;
    } else if (isLoadMore) {
      _currentPage++;
    }

    final filterState = filterBloc.state;

    final request = PostInvoiceListRequest(
      page: _currentPage,
      limit: 50,
      search: _searchQuery,
      status: statusValues[selectedFilterIndex],
      divisiKode: filterState.selectedDivisiKode,
    );

    dashboardBloc
        .add(DashboardGetPostInvoiceList(request, isLoadMore: isLoadMore));
  }

  void _onScrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (!_isLoadingMore) {
        final state = dashboardBloc.state;
        if (state.postInvoiceList?.hasMoreData == true) {
          setState(() => _isLoadingMore = true);
          _loadPostInvoiceList(isLoadMore: true);
        }
      }
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query.isEmpty ? null : query;
    });
    _loadPostInvoiceList(isRefresh: true);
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
        title: 'Filter Post Invoice',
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
            if (state is DashboardError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
            if (_isLoadingMore && state.postInvoiceList != null) {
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
            _loadPostInvoiceList(isRefresh: true);
          },
        ),
      ],
      child: BlocBuilder<DashboardBloc, DashboardState>(
        bloc: dashboardBloc,
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              _loadPostInvoiceList(isRefresh: true);
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.all(context.rsP(mobile: 16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.rsH(mobile: 16),
                children: [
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
                      _loadPostInvoiceList(isRefresh: true);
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
      isLoading: state.postInvoiceSummary == null,
      errorMessage: (state is DashboardError) ? state.error : '',
      onRetry: () {
        dashboardBloc.add(DashboardGetPostInvoiceSummary());
      },
      child: StatsCardsSection(
        type: "Post",
        totalCount: state.postInvoiceSummary?.totalCount ?? '0',
        inProgressCount: state.postInvoiceSummary?.inProgressCount ?? '0',
        completedCount: state.postInvoiceSummary?.completedCount ?? '0',
      ),
    );
  }

  Widget _buildInvoiceList(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        emptyWhen: state.postInvoiceList != null &&
            (state.postInvoiceList?.data.isEmpty ?? true) &&
            state is! DashboardError,
        isLoading: state.postInvoiceList == null,
        errorMessage:
            (state is DashboardError) ? state.error : 'Tidak ada data invoice',
        onRetry: () {
          _loadPostInvoiceList(isRefresh: true);
        },
        child: _buildInvoiceCard(
            state.postInvoiceList ?? PostInvoiceListUiModel.skeleton()));
  }

  Widget _buildInvoiceCard(PostInvoiceListUiModel postInvoiceList) {
    return Column(
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: postInvoiceList.data.length,
          separatorBuilder: (context, index) =>
              SizedBox(height: context.rsH(mobile: 16)),
          itemBuilder: (context, index) {
            final invoice = postInvoiceList.data[index];
            return InvoiceCard(
              docType: 'post',
              invType: '',
              contractType: invoice.jenisKontrak,
              division: invoice.namaDivisi,
              companyName: invoice.namaPerusahaan,
              amount: invoice.nilai,
              bapNumber: invoice.noBap,
              project: invoice.projectName,
              canVerify: invoice.canVerify,
              status: invoice.statusPostInvoice,
              projectId: invoice.id.toString(),
              milestones: invoice.milestones,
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
