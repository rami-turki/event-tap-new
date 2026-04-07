import 'dart:ui';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/core/widgets/app_shimmer.dart';
import 'package:event_tap/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:event_tap/features/favorites/presentation/bloc/favorite_event.dart';
import 'package:event_tap/features/favorites/presentation/bloc/favorite_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CatsContainer extends StatefulWidget {
  final VoidCallback onTap;
  final String image;
  final bool catsScreen;
  final String catName;
  final int id;
  final bool isFavorite;
  const CatsContainer({
    required this.onTap,
    super.key,
    required this.image,
    required this.id,
    required this.catsScreen,
    required this.catName,
    required this.isFavorite,
  });

  @override
  State<CatsContainer> createState() => _CatsContainerState();
}

class _CatsContainerState extends State<CatsContainer> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final cachedBytes = sl<CacheHelper>().getImageBytes(widget.image);

    return BlocConsumer<FavoriteBloc, FavoriteState>(
      listener: (context, state) {},
      builder: (context, state) {
        return GestureDetector(
          onTap: widget.onTap,
          child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Stack(
              children: [
                // logo
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 2.0),
                    child: cachedBytes != null
                        ? Image.memory(
                            cachedBytes,
                            fit: BoxFit.cover,
                            height: double.infinity,
                            width: double.infinity,
                            gaplessPlayback: true,
                            frameBuilder: (context, child, frame, wasSync) {
                              if (wasSync || frame != null) return child;
                              return const _CatsImageShimmer();
                            },
                          )
                        : Image.network(
                            widget.image,
                            fit: BoxFit.cover,
                            height: double.infinity,
                            width: double.infinity,
                            frameBuilder: (context, child, frame, wasSync) {
                              if (wasSync || frame != null) return child;
                              return const _CatsImageShimmer();
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(color: Colors.black26);
                            },
                          ),
                  ),
                ),
                // name
                Center(
                  child: Text(
                    widget.catName,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (widget.catsScreen)
                  IconButton(
                    onPressed: () {
                      context.read<FavoriteBloc>().add(
                        ToggleFavorite([widget.id]),
                      );
                      setState(() {
                        _isFavorite = !_isFavorite;
                      });
                    },
                    icon: Icon(
                      Icons.favorite_outlined,
                      color: _isFavorite ? Colors.red : Colors.white,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CatsImageShimmer extends StatelessWidget {
  const _CatsImageShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: AppShimmer(child: Container(color: Colors.white)),
    );
  }
}
