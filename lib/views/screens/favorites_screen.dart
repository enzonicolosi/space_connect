import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/debris_viewmodel.dart';
import '../../viewmodels/favorites_viewmodel.dart';
import '../widgets/debris_card.dart';
import 'debris_detail_screen.dart';

/// Tela de favoritos — persiste entre sessões via SharedPreferences.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Consumer2<FavoritesViewModel, DebrisViewModel>(
        builder: (_, favVm, debrisVm, __) {
          final favorites = debrisVm.debrisList
              .where((d) => favVm.isFavorite(d.id))
              .toList();

          if (favorites.isEmpty) {
            return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.star_border_rounded, color: Colors.white24, size: 64),
              const SizedBox(height: 16),
              const Text('Nenhum favorito ainda', style: TextStyle(color: Colors.white54, fontSize: 16)),
              const SizedBox(height: 8),
              const Text('Toque na ⭐ em qualquer debris para salvar', style: TextStyle(color: Colors.white38, fontSize: 13)),
            ]));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (ctx, i) {
              final d = favorites[i];
              return DebrisCard(
                debris: d,
                onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DebrisDetailScreen(debris: d))),
              );
            },
          );
        },
      ),
    );
  }
}
