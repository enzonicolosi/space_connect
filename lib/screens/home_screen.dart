import 'package:flutter/material.dart';
import '../models/debris_model.dart';
import '../services/debris_service.dart';
import '../widgets/debris_card.dart';
import '../widgets/stats_chart.dart';
import 'debris_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = DebrisService();
  List<DebrisItem> _list = [];
  Map<String, int> _summary = {};
  bool _loading = true;
  int _navIndex = 0;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list    = await _service.fetchDebrisList();
    final summary = await _service.fetchRiskSummary();
    setState(() { _list = list; _summary = summary; _loading = false; });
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
        actions: [IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: _load)],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B35)))
          : RefreshIndicator(
              onRefresh: _load,
              color: const Color(0xFFFF6B35),
              child: CustomScrollView(slivers: [
                SliverToBoxAdapter(child: _banner()),
                SliverToBoxAdapter(child: _summaryCards()),
                SliverToBoxAdapter(child: _chart()),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: Text('Debris Detectados', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
                SliverList(delegate: SliverChildBuilderDelegate(
                  (ctx, i) => DebrisCard(
                    debris: _list[i],
                    onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DebrisDetailScreen(debris: _list[i]))),
                  ),
                  childCount: _list.length,
                )),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ]),
            ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF111827),
        selectedIndex: _navIndex,
        indicatorColor: const Color(0xFFFF6B35).withOpacity(0.2),
        onDestinationSelected: (i) {
          setState(() => _navIndex = i);
          if (i == 1) Navigator.pushNamed(context, '/debris');
          if (i == 2) Navigator.pushNamed(context, '/about');
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_rounded),  label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.list_rounded),        label: 'Debris'),
          NavigationDestination(icon: Icon(Icons.info_rounded),        label: 'Sobre'),
        ],
      ),
    );
  }

  Widget _banner() {
    final c = _summary['critical'] ?? 0;
    if (c == 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFF3B30).withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFF3B30).withOpacity(0.4)),
      ),
      child: Row(children: [
        const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF3B30), size: 22),
        const SizedBox(width: 10),
        Expanded(child: Text('$c objeto(s) em nível CRÍTICO em órbita', style: const TextStyle(color: Color(0xFFFF3B30), fontSize: 13, fontWeight: FontWeight.w600))),
      ]),
    );
  }

  Widget _summaryCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        _SCard(label: 'Total',      value: '${_list.length}',              color: const Color(0xFF4ECDC4), icon: Icons.blur_on_rounded),
        const SizedBox(width: 10),
        _SCard(label: 'Críticos',   value: '${_summary['critical'] ?? 0}', color: const Color(0xFFFF3B30), icon: Icons.dangerous_rounded),
        const SizedBox(width: 10),
        _SCard(label: 'Alto Risco', value: '${_summary['high'] ?? 0}',     color: const Color(0xFFFF9500), icon: Icons.warning_rounded),
      ]),
    );
  }

  Widget _chart() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Distribuição por Risco', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          RiskPieChart(riskData: _summary),
        ]),
      ),
    );
  }
}

class _SCard extends StatelessWidget {
  final String label, value;
  final Color color;
  final IconData icon;
  const _SCard({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Column(children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.white54)),
        ]),
      ),
    );
  }
}
