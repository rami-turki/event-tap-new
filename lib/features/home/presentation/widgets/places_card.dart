import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/presentation/widgets/spacer_bottom_10.dart';
import 'package:flutter/material.dart';

class PlacesCard extends StatelessWidget {
  final String eventImage;
  final String eventTitle;
  final String catName;
  final String locationName;
  final String date;
  final double rate;
  final String description;
  const PlacesCard({
    super.key,
    required this.eventImage,
    required this.eventTitle,
    required this.catName,
    required this.locationName,
    required this.date,
    required this.rate,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final double infoTextMaxWidth = MediaQuery.sizeOf(context).width * 0.28;
    final cachedBytes = sl<CacheHelper>().getImageBytes(eventImage);

    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.6,
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: eventImage.trim().isEmpty
                  ? Container(
                      height: 120,
                      width: double.infinity,
                      color: AppColors.lightGray,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: AppColors.gray,
                        size: 28,
                      ),
                    )
                  : (cachedBytes != null
                        ? Image.memory(
                            cachedBytes,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                          )
                        : Image.network(
                            eventImage,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 120,
                                width: double.infinity,
                                color: AppColors.lightGray,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.broken_image_outlined,
                                  color: AppColors.gray,
                                  size: 28,
                                ),
                              );
                            },
                          )),
            ),

            SizedBox(height: 5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SpacerBottom10(
                    child: Text(
                      eventTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Wrap(
                    direction: Axis.vertical,
                    spacing: 10,
                    runSpacing: 6,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.category, color: AppColors.deepPink),
                          SizedBox(width: 5),
                          SizedBox(
                            width: infoTextMaxWidth,
                            child: Text(
                              catName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.gray,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.location_on, color: AppColors.deepPink),
                          SizedBox(width: 5),
                          SizedBox(
                            width: infoTextMaxWidth,
                            child: Text(
                              locationName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.gray,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Row(
                      //   mainAxisSize: MainAxisSize.min,
                      //   children: [
                      //     Icon(Icons.date_range, color: AppColors.deepPink),
                      //     SizedBox(width: 5),
                      //     Text(
                      //       formattedDate,
                      //       style: TextStyle(
                      //         color: AppColors.gray,
                      //         fontSize: 14,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  // rating stars
                  Row(
                    children: [
                      Icon(Icons.star, color: AppColors.deepPink),
                      Text(
                        rate.toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.gray,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.black, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
