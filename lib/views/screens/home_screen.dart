import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/debris_viewmodel.dart';
import '../../viewmodels/settings_viewmodel.dart';
import '../widgets/debris_card.dart';
import '../widgets/stats_chart.dart';
import 'debris_detail_screen.dart';

/// VIEW — Dashboard principal.
/// Não contém lógica: toda lógica está no DebrisViewModel.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    // Dispara carregamento via ViewModel logo após o build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DebrisViewModel>().loadDebris();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.satellite_alt_rounded, color: Color(0xFFFF6B35), size: 20),
          SizedBox(width: 8),
          Text('Space Connect', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
        ]),
        actions: [
          // Toggle alertas via SettingsViewModel
          Consumer<SettingsViewModel>(
            builder: (_, vm, __) => IconButton(
              icon: Icon(vm.alertsEnabled ? Icons.notifications_active_rounded : Icons.notifications_off_rounded,
                  color: vm.alertsEnabled ? const Color(0xFFFF6B35) : Colors.white38),
              onPressed: vm.toggleAlerts,
              tooltip: 'Alertas',
            ),
          ),
          Consumer<DebrisViewModel>(
            builder: (_, vm, __) => IconButton(
              icon: const Icon(Icons.refresh_rounded),
              onPressed: vm.loadDebris,
            ),
          ),
        ],
      ),
      body: Consumer<DebrisViewModel>(
        builder: (_, vm, __) {
          if (vm.state == ViewState.loading) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B35)));
          }
          if (vm.state == ViewState.error) {
            return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFFF3B30), size: 48),
              const SizedBox(height: 12),
              Text(vm.errorMessage, style: const TextStyle(color: Colors.white54), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: vm.loadDebris, child: const Text('Tentar novamente')),
            ]));
          }
          return RefreshIndicator(
            onRefresh: vm.loadDebris,
            color: const Color(0xFFFF6B35),
            child: CustomScrollView(slivers: [
              SliverToBoxAdapter(child: _banner(vm)),
              SliverToBoxAdapter(child: _summaryCards(vm)),
              SliverToBoxAdapter(child: _chart(vm)),
              const SliverToBoxAdapter(child: Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Text('Debris Detectados', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              )),
              SliverList(delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final d = vm.debrisList[i];
                  return DebrisCard(debris: d, onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DebrisDetailScreen(debris: d))));
                },
                childCount: vm.debrisList.length,
              )),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ]),
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF111827),
        selectedIndex: _navIndex,
        indicatorColor: const Color(0xFFFF6B35).withOpacity(0.2),
        onDestinationSelected: (i) {
          setState(() => _navIndex = i);
          if (i == 1) Navigator.pushNamed(context, '/debris');
          if (i == 2) Navigator.pushNamed(context, '/favorites');
          if (i == 3) Navigator.pushNamed(context, '/about');
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_rounded),   label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.list_rounded),         label: 'Debris'),
          NavigationDestination(icon: Icon(Icons.star_rounded),         label: 'Favoritos'),
          NavigationDestination(icon: Icon(Icons.info_rounded),         label: 'Sobre'),
        ],
      ),
    );
  }

  Widget _banner(DebrisViewModel vm) {
    if (vm.criticalCount == 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: const Color(0xFFFF3B30).withOpacity(0.12), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFF3B30).withOpacity(0.4))),
      child: Row(children: [
        const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF3B30), size: 22),
        const SizedBox(width: 10),
        Expanded(child: Text('${vm.criticalCount} objeto(s) em nível CRÍTICO em órbita', style: const TextStyle(color: Color(0xFFFF3B30), fontSize: 13, fontWeight: FontWeight.w600))),
      ]),
    );
  }

  Widget _summaryCards(DebrisViewModel vm) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        _SCard(label: 'Total',      value: '${vm.totalCount}',    color: const Color(0xFF4ECDC4), icon: Icons.blur_on_rounded),
        const SizedBox(width: 10),
        _SCard(label: 'Críticos',   value: '${vm.criticalCount}', color: const Color(0xFFFF3B30), icon: Icons.dangerous_rounded),
        const SizedBox(width: 10),
        _SCard(label: 'Alto Risco', value: '${vm.highCount}',     color: const Color(0xFFFF9500), icon: Icons.warning_rounded),
      ]),
    );
  }

  Widget _chart(DebrisViewModel vm) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Distribuição por Risco', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 16),
        RiskPieChart(riskData: vm.riskSummary),
      ])),
    );
  }
}

class _SCard extends StatelessWidget {
  final String label, value; final Color color; final IconData icon;
  const _SCard({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withOpacity(0.25))),
      child: Column(children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.white54)),
      ]),
    ),
  );
}
