import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:score/core/common/custom_image_viewer.dart';
import 'package:score/core/constant/app_images.dart';
import 'package:score/core/routes/route_names.dart';
import 'package:score/feature/home/presentation/logic/home_cubit.dart';
import 'package:score/feature/home/presentation/logic/home_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: TextStyle(fontSize: 16, color: Colors.red[700]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeCubit>().getSports();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is HomeLoaded) {
            if (state.sports.isEmpty) {
              return const Center(child: Text('No sports available'));
            }

            return SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                children: [
                  // Custom Header - Edge to Edge
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.grey[900]!, Colors.grey[800]!],
                      ),
                    ),
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                // App Icon/Logo

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Score App',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Watch Live Sports',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.8),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Leagues Button
                                InkWell(
                                  onTap: () {
                                    context.push(RouteNames.leagues);
                                  },
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.emoji_events,
                                      color: Colors.white,
                                      size: 28,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Sports count
                            Row(
                              children: [
                                Icon(
                                  Icons.sports,
                                  color: Colors.white.withOpacity(0.8),
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${state.sports.length} Sports Available',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Sports Grid
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        context.read<HomeCubit>().getSports();
                      },
                      child: GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.1,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: state.sports.length,
                        itemBuilder: (context, index) {
                          final sport = state.sports[index];
                          final colors = _getSportGradient(sport.id);

                          return Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                context.push(
                                  RouteNames.getMatchRoute(sport.id),
                                );
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: colors,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors[0].withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  children: [
                                    // Background Pattern
                                    Positioned(
                                      right: -20,
                                      bottom: -20,
                                      child: Icon(
                                        _getSportIcon(sport.id),
                                        size: 100,
                                        color: Colors.white.withOpacity(0.1),
                                      ),
                                    ),
                                    // Content
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Icon
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(
                                                0.2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              _getSportIcon(sport.id),
                                              color: Colors.white,
                                              size: 28,
                                            ),
                                          ),
                                          // Sport Name
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                sport.name,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  const Text(
                                                    'Watch Now',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Icon(
                                                    Icons.arrow_forward,
                                                    color: Colors.white,
                                                    size: 12,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('Welcome to Score App'));
        },
      ),
    );
  }

  List<Color> _getSportGradient(String sportId) {
    final gradients = {
      'football': [const Color(0xFF4CAF50), const Color(0xFF388E3C)],
      'basketball': [const Color(0xFFFF6F00), const Color(0xFFE65100)],
      'american-football': [const Color(0xFF8B4513), const Color(0xFF654321)],
      'hockey': [const Color(0xFF1E88E5), const Color(0xFF1565C0)],
      'baseball': [const Color(0xFFD32F2F), const Color(0xFFC62828)],
      'motor-sports': [const Color(0xFF455A64), const Color(0xFF263238)],
      'fight': [const Color(0xFFE53935), const Color(0xFFC62828)],
      'tennis': [const Color(0xFFFBC02D), const Color(0xFFF9A825)],
      'rugby': [const Color(0xFF6A1B9A), const Color(0xFF4A148C)],
      'golf': [const Color(0xFF43A047), const Color(0xFF2E7D32)],
      'billiards': [const Color(0xFF00796B), const Color(0xFF004D40)],
      'afl': [const Color(0xFFFF5722), const Color(0xFFE64A19)],
      'darts': [const Color(0xFF0288D1), const Color(0xFF01579B)],
      'cricket': [const Color(0xFF1976D2), const Color(0xFF0D47A1)],
      'other': [const Color(0xFF757575), const Color(0xFF424242)],
    };
    return gradients[sportId] ?? [Colors.grey[700]!, Colors.grey[800]!];
  }

  IconData _getSportIcon(String sportId) {
    final icons = {
      'football': Icons.sports_soccer,
      'basketball': Icons.sports_basketball,
      'american-football': Icons.sports_football,
      'hockey': Icons.sports_hockey,
      'baseball': Icons.sports_baseball,
      'motor-sports': Icons.directions_car,
      'fight': Icons.sports_mma,
      'tennis': Icons.sports_tennis,
      'rugby': Icons.sports_rugby,
      'golf': Icons.sports_golf,
      'billiards': Icons.casino,
      'afl': Icons.sports_football,
      'darts': Icons.gps_fixed,
      'cricket': Icons.sports_cricket,
      'other': Icons.sports,
    };
    return icons[sportId] ?? Icons.sports;
  }
}
