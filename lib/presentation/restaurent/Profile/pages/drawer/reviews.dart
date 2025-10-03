import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:redacted/redacted.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/star_view.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/review_models.dart';

final List<StarData> starData = [
  StarData(filledStars: 5, outlinedStars: 0, text: '5000'),
  StarData(filledStars: 4, outlinedStars: 1, text: '2000'),
  StarData(filledStars: 3, outlinedStars: 2, text: '1000'),
  StarData(filledStars: 2, outlinedStars: 3, text: '500'),
  StarData(filledStars: 1, outlinedStars: 4, text: '250'),
];

// Dummy data models
class DummyUser {
  final String name;
  DummyUser({required this.name});
}

class DummyReview {
  final String orderId;
  final String rating;
  final String review;
  final DummyUser user;
  final DateTime createdAt;

  DummyReview({
    required this.orderId,
    required this.rating,
    required this.review,
    required this.user,
    required this.createdAt,
  });
}

class ReviewsScreen extends StatefulWidget {
  ReviewsScreen({
    super.key,
  });

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final String screenKey = "review-screen";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileEvent.fetchVendorReviews(
        serviceCode: 'resto',
        id: context.read<ProfileBloc>().state.loggedVendorDetails!.id!));
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Reviews",
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state.loading) {
            return const ReviewScreenShimmer();
          }

          final reviews = state.reviews;

          // Compute average rating and counts (handle empty)
          double avg = 0;
          final Map<int, int> ratingCounts = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
          if (reviews.isNotEmpty) {
            for (final r in reviews) {
              final val = double.tryParse(r.rating) ?? 0;
              avg += val;
              final intStar = val.round().clamp(1, 5);
              ratingCounts[intStar] = (ratingCounts[intStar] ?? 0) + 1;
            }
            avg = avg / reviews.length;
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            child: Column(
              children: [
                EntryAnimation(
                  screenKey: screenKey,
                  delay: const Duration(milliseconds: 100),
                  child: Container(
                    padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius:
                            BorderRadius.circular(Dimensions.RADIUS_LARGE)),
                    child: Row(
                      children: [
                        Text((reviews.isEmpty ? 0 : avg).toStringAsFixed(1),
                            style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: 36)),
                        SizedBox(
                          width: Dimensions.PADDING_SIZE_DEFAULT,
                        ),
                        SvgPicture.asset(Images.starout),
                        SizedBox(
                          width: Dimensions.PADDING_SIZE_DEFAULT,
                        ),
                        Container(
                          width: 1,
                          height: width / 3.5,
                          color: const Color(0xffEDEDED),
                        ),
                        SizedBox(
                          width: Dimensions.PADDING_SIZE_DEFAULT,
                        ),
                        Expanded(
                          child: SizedBox(
                            child: ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: 5,
                              itemBuilder: (context, index) {
                                final star = 5 - index; // 5..1
                                return StarRowWidget(
                                  starData: StarData(
                                    filledStars: star,
                                    outlinedStars: 5 - star,
                                    text: ratingCounts[star].toString(),
                                  ),
                                );
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: Dimensions.PADDING_SIZE_DEFAULT,
                ),
                if (reviews.isEmpty)
                  const Center(child: Text("No reviews"))
                else
                  ReviewsList(reviewList: reviews)
              ],
            ),
          );
        },
      ),
    );
  }
}

class ReviewsList extends StatelessWidget {
  const ReviewsList({super.key, required this.reviewList});
  final String screenKey = "review-screen";
  final List<VendorReview> reviewList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: reviewList.length,
      itemBuilder: (context, index) {
        VendorReview review = reviewList[index];
        return EntryAnimation(
          screenKey: screenKey,
          delay: Duration(milliseconds: 200 + (index * 100)),
          child: Container(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffF8F8FA),
                          borderRadius: BorderRadius.circular(5)),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text("Order ID: ${review.orderId}",
                            style: poppinsRegular.copyWith(
                                color: Theme.of(context).hintColor,
                                fontSize: Dimensions.fontSizeSmall)),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StarRowWidget(
                            starData: StarData(
                                filledStars:
                                    double.parse(review.rating).toInt(),
                                outlinedStars:
                                    5 - double.parse(review.rating).toInt(),
                                text: "")),
                        const SizedBox(width: 8),
                        Text(
                          review.formattedTime,
                          style: poppinsRegular.copyWith(
                              color: Theme.of(context).hintColor,
                              fontSize: Dimensions.fontSizeSmall),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: Dimensions.PADDING_SIZE_SMALL,
                ),
                Text(
                  review.user.name,
                  style: poppinsRegular.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeSmall,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: Dimensions.PADDING_SIZE_SMALL,
                ),
                Text(
                  review.review,
                  style: poppinsRegular.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeSmall),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ReviewScreenShimmer extends StatelessWidget {
  const ReviewScreenShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 130,
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Rating 4 s").redacted(
                        context: context,
                        redact: true,
                        configuration: RedactedConfiguration(
                          redactedColor: const Color(0xffe6e6e6),
                          animationDuration: const Duration(milliseconds: 800),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Column(
                    children: [
                      ...List.generate(
                        4,
                        (index) => Padding(
                          padding: const EdgeInsets.only(bottom: 5.0),
                          child: const Text("Rating 4 s").redacted(
                            context: context,
                            redact: true,
                            configuration: RedactedConfiguration(
                              redactedColor: const Color(0xffe6e6e6),
                              animationDuration:
                                  const Duration(milliseconds: 800),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ).redacted(
              context: context,
              redact: true,
              configuration: RedactedConfiguration(
                redactedColor: const Color(0xffd6d6d6),
                animationDuration: const Duration(milliseconds: 800),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Container(
                      height: 80,
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Rating 4 s sdfsdfdfd").redacted(
                            context: context,
                            redact: true,
                            configuration: RedactedConfiguration(
                              redactedColor: const Color(0xffe6e6e6),
                              animationDuration:
                                  const Duration(milliseconds: 800),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text("Rating 4 stars for review zc sdfsffsdf")
                              .redacted(
                            context: context,
                            redact: true,
                            configuration: RedactedConfiguration(
                              redactedColor: const Color(0xffe6e6e6),
                              animationDuration:
                                  const Duration(milliseconds: 800),
                            ),
                          )
                        ],
                      ),
                    ).redacted(
                      context: context,
                      redact: true,
                      configuration: RedactedConfiguration(
                        redactedColor: const Color(0xffd6d6d6),
                        animationDuration: const Duration(milliseconds: 800),
                      ),
                    ),
                separatorBuilder: (context, index) => const SizedBox(
                      height: 10,
                    ),
                itemCount: 6)
          ],
        ),
      ),
    );
  }
}
