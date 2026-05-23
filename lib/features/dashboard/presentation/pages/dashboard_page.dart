import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:go_router/go_router.dart';
import 'package:template/core/extensions/context_extensions.dart';
import 'package:template/features/auth/presentation/controllers/auth_controller.dart';
import 'package:template/features/auth/presentation/providers/auth_providers.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  int _selectedIndex = 0;
  bool _isAscending = true;
  int _sortColumnIndex = 0;

  // Mock enterprise data to fill DataTable2
  final List<Map<String, dynamic>> _allTransactions = [
    {'id': 'TXN001', 'client': 'Acme Corp', 'amount': 15200.0, 'status': 'completed', 'date': '2026-05-15'},
    {'id': 'TXN002', 'client': 'Globex Ltd', 'amount': 9300.0, 'status': 'pending', 'date': '2026-05-16'},
    {'id': 'TXN003', 'client': 'Initech Inc', 'amount': 4200.5, 'status': 'failed', 'date': '2026-05-14'},
    {'id': 'TXN004', 'client': 'Umbrella Co', 'amount': 32400.0, 'status': 'completed', 'date': '2026-05-12'},
    {'id': 'TXN005', 'client': 'Hooli Tech', 'amount': 11800.0, 'status': 'completed', 'date': '2026-05-17'},
    {'id': 'TXN006', 'client': 'Soylent Corp', 'amount': 6500.0, 'status': 'pending', 'date': '2026-05-16'},
    {'id': 'TXN007', 'client': 'Veer Systems', 'amount': 8900.0, 'status': 'completed', 'date': '2026-05-11'},
  ];

  late List<Map<String, dynamic>> _filteredTransactions;

  @override
  void initState() {
    super.initState();
    _filteredTransactions = List.from(_allTransactions);
  }

  void _filterData(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredTransactions = List.from(_allTransactions);
      } else {
        _filteredTransactions = _allTransactions
            .where((txn) =>
                txn['client'].toString().toLowerCase().contains(query.toLowerCase()) ||
                txn['id'].toString().toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _sort<T>(Comparable<T> Function(Map<String, dynamic> txn) getField, int columnIndex, bool ascending) {
    _filteredTransactions.sort((a, b) {
      final aValue = getField(a);
      final bValue = getField(b);
      return ascending ? Comparable.compare(aValue, bValue) : Comparable.compare(bValue, aValue);
    });
    setState(() {
      _sortColumnIndex = columnIndex;
      _isAscending = ascending;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final user = authState is AuthAuthenticated ? authState.user : null;
    final isDesktop = context.isDesktop;

    if (user == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Side navigation drawer for desktop, bottom navigation for mobile
    return Scaffold(
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(context, user),
          Expanded(
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  'Dashboard Overview',
                  style: TextStyle(fontWeight: FontWeight.bold, color: context.colors.onSurface),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings_outlined),
                    onPressed: () => context.push('/settings'),
                  ),
                  context.widthBoxSmall,
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: context.colors.primary.withOpacity(0.1),
                    child: Text(
                      user.displayName != null ? user.displayName!.substring(0, 2).toUpperCase() : 'US',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.colors.primary),
                    ),
                  ),
                  context.widthBoxMedium,
                ],
                elevation: 0,
                backgroundColor: Colors.transparent,
              ),
              bottomNavigationBar: !isDesktop
                  ? BottomNavigationBar(
                      currentIndex: _selectedIndex,
                      onTap: (index) {
                        if (index == 1) {
                          context.push('/settings');
                        } else {
                          setState(() => _selectedIndex = index);
                        }
                      },
                      items: const [
                        BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Analytics'),
                        BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
                      ],
                    )
                  : null,
              body: SingleChildScrollView(
                padding: context.paddingAllMedium,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Welcome Title
                    Text(
                      'Welcome back, ${user.displayName ?? 'Administrator'} 👋',
                      style: context.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                    ).animate().fade(duration: 400.ms).slideX(begin: -0.05, end: 0),
                    context.heightBoxSmall,
                    Text(
                      'Here is your enterprise analysis overview for today.',
                      style: TextStyle(color: context.colors.onSurface.withOpacity(0.6)),
                    ).animate().fade(delay: 100.ms, duration: 400.ms),
                    context.heightBoxLarge,

                    // KPI cards
                    _buildKPIGrid(context),
                    context.heightBoxLarge,

                    // Responsive Analytics section: Chart & DataTable side by side on desktop
                    if (isDesktop)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: _buildChartCard(context)),
                          context.widthBoxMedium,
                          Expanded(flex: 2, child: _buildQuickStatsCard(context)),
                        ],
                      )
                    else ...[
                      _buildChartCard(context),
                      context.heightBoxMedium,
                      _buildQuickStatsCard(context),
                    ],
                    context.heightBoxLarge,

                    // Data Table Section
                    _buildTransactionsCard(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, UserEntity user) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(right: BorderSide(color: context.colors.onSurface.withOpacity(0.08))),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                Icon(Icons.dashboard_customize_rounded, size: 28, color: context.colors.primary),
                context.widthBoxSmall,
                const Text(
                  'Antigravity ERP',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _buildSidebarItem(Icons.analytics_outlined, 'Analytics Dashboard', true),
                _buildSidebarItem(Icons.settings_outlined, 'System Settings', false, onTap: () {
                  context.push('/settings');
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              color: context.colors.primary.withOpacity(0.05),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                title: Text(user.displayName ?? 'Admin'),
                subtitle: const Text('Administrator'),
                trailing: IconButton(
                  icon: Icon(Icons.logout_rounded, color: context.colors.error),
                  onPressed: () {
                    ref.read(authControllerProvider.notifier).logout();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String title, bool active, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: active ? context.colors.primary : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: active ? FontWeight.bold : FontWeight.normal,
          color: active ? context.colors.primary : null,
        ),
      ),
      selected: active,
      selectedTileColor: context.colors.primary.withOpacity(0.05),
      onTap: onTap,
    );
  }

  Widget _buildKPIGrid(BuildContext context) {
    final columns = context.isMobile ? 2 : (context.isTablet ? 2 : 4);
    
    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.6,
      children: [
        _buildKPICard(context, 'Total Sales', '\$84,200', '+12.4%', Icons.monetization_on_outlined, Colors.green),
        _buildKPICard(context, 'Active Leads', '1,420', '+8.2%', Icons.people_outline, Colors.blue),
        _buildKPICard(context, 'Pending Tasks', '24', '-4.1%', Icons.task_alt_outlined, Colors.orange),
        _buildKPICard(context, 'Success Rate', '98.6%', '+1.2%', Icons.trending_up_rounded, Colors.purple),
      ],
    ).animate().fade(delay: 150.ms, duration: 450.ms).slideY(begin: 0.05, end: 0);
  }

  Widget _buildKPICard(BuildContext context, String label, String value, String change, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: context.paddingAllMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurface.withOpacity(0.6)),
                ),
                Icon(icon, color: color),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: context.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                context.heightBoxSmall,
                Row(
                  children: [
                    Icon(
                      change.startsWith('+') ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                      size: 14,
                      color: change.startsWith('+') ? Colors.green : Colors.red,
                    ),
                    Text(
                      change,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: change.startsWith('+') ? Colors.green : Colors.red,
                      ),
                    ),
                    const Text(' vs last week', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: context.paddingAllMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sales Trend Analysis (2026)',
              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            context.heightBoxLarge,
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 3),
                        FlSpot(1, 4.5),
                        FlSpot(2, 4),
                        FlSpot(3, 7),
                        FlSpot(4, 5.5),
                        FlSpot(5, 8.5),
                      ],
                      isCurved: true,
                      color: context.colors.primary,
                      barWidth: 4,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: context.colors.primary.withOpacity(0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildQuickStatsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: context.paddingAllMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Performance Summary',
              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            context.heightBoxMedium,
            _buildCircularIndicator('System Load', 0.24, Colors.blue),
            const Divider(height: 24),
            _buildCircularIndicator('Server Health', 0.94, Colors.green),
          ],
        ),
      ),
    ).animate().fade(delay: 250.ms, duration: 400.ms);
  }

  Widget _buildCircularIndicator(String title, double percentage, Color color) {
    return Row(
      children: [
        SizedBox(
          height: 50,
          width: 50,
          child: CircularProgressIndicator(
            value: percentage,
            strokeWidth: 6,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        context.widthBoxMedium,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text('${(percentage * 100).toInt()}% Operational', style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: context.paddingAllMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Transactions',
                  style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 250,
                  height: 40,
                  child: TextField(
                    onChanged: _filterData,
                    decoration: InputDecoration(
                      hintText: 'Search client...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            context.heightBoxMedium,
            SizedBox(
              height: 320,
              child: DataTable2(
                columnSpacing: 12,
                horizontalMargin: 12,
                minWidth: 600,
                sortColumnIndex: _sortColumnIndex,
                sortAscending: _isAscending,
                columns: [
                  DataColumn2(
                    label: const Text('TXN ID'),
                    size: ColumnSize.S,
                    onSort: (columnIndex, ascending) {
                      _sort<String>((txn) => txn['id'] as String, columnIndex, ascending);
                    },
                  ),
                  DataColumn2(
                    label: const Text('Client Company'),
                    size: ColumnSize.L,
                    onSort: (columnIndex, ascending) {
                      _sort<String>((txn) => txn['client'] as String, columnIndex, ascending);
                    },
                  ),
                  DataColumn2(
                    label: const Text('Amount'),
                    size: ColumnSize.M,
                    numeric: true,
                    onSort: (columnIndex, ascending) {
                      _sort<num>((txn) => txn['amount'] as num, columnIndex, ascending);
                    },
                  ),
                  const DataColumn2(
                    label: Text('Status'),
                    size: ColumnSize.M,
                  ),
                  const DataColumn2(
                    label: Text('Date'),
                    size: ColumnSize.S,
                  ),
                ],
                rows: _filteredTransactions.map((txn) {
                  final status = txn['status'] as String;
                  Color statusColor = Colors.grey;
                  if (status == 'completed') statusColor = Colors.green;
                  if (status == 'pending') statusColor = Colors.orange;
                  if (status == 'failed') statusColor = Colors.red;

                  return DataRow2(
                    cells: [
                      DataCell(Text(txn['id'] as String, style: const TextStyle(fontWeight: FontWeight.bold))),
                      DataCell(Text(txn['client'] as String)),
                      DataCell(Text('\$${(txn['amount'] as double).toStringAsFixed(2)}')),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            status.toUpperCase(),
                            style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      DataCell(Text(txn['date'] as String)),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 300.ms, duration: 400.ms);
  }
}
