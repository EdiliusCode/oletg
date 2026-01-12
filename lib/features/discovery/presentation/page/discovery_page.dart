import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../providers/discovery_providers.dart';
import '../widgets/swipe_card.dart';

class DiscoveryPage extends ConsumerWidget {
  const DiscoveryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(discoveryUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Découvertes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // TODO: ouvrir la page profil
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.background,
              Color(0xFFE8FFF4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: users.isEmpty
              ? const Center(
                  child:
                      Text("Aucun profil pour l'instant. Reviens plus tard 👀"),
                )
              : Column(
                  children: [
                    Expanded(
                      child: Swiper(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return SwipeCard(user: user);
                        },
                        layout: SwiperLayout.STACK,
                        itemWidth: MediaQuery.of(context).size.width,
                        itemHeight:
                            MediaQuery.of(context).size.height * 0.75,
                        viewportFraction: 0.9,
                        scale: 0.95,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildBottomActions(context),
                  ],
                ),
        ),
      ),
    );
  }

  void _onLike(String userId) {
    // TODO: plus tard, appeler le usecase likeUser(userId)
    debugPrint('Like $userId');
  }

  void _onPass(String userId) {
    // TODO: plus tard, appeler le usecase passUser(userId)
    debugPrint('Pass $userId');
  }

  Widget _buildBottomActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0, top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _circleButton(
            context: context,
            icon: Icons.close,
            color: AppColors.red,
            onTap: () {
              // TODO: plus tard, déclencher swipe left programmatique
            },
          ),
          const SizedBox(width: 32),
          _circleButton(
            context: context,
            icon: Icons.star,
            color: AppColors.yellow,
            onTap: () {
              // TODO: plus tard, super like
            },
          ),
          const SizedBox(width: 32),
          _circleButton(
            context: context,
            icon: Icons.favorite,
            color: AppColors.green,
            onTap: () {
              // TODO: plus tard, déclencher swipe right programmatique
            },
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(32),
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.15),
              Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 30),
        ),
      ),
    );
  }
}
