import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:redacted/redacted.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/star_view.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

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

  // Dummy data
  final double totalRating = 4.5;
  final Map<int, int> ratingCounts = {
    5: 45,
    4: 23,
    3: 12,
    2: 5,
    1: 2,
  };

  final List<DummyReview> dummyReviews = [
    DummyReview(
      orderId: "ORD001",
      rating: "5",
      review:
          "Excellent service! The technician was very professional and completed the job quickly. Highly recommended!",
      user: DummyUser(name: "John Smith"),
      createdAt: DateTime(2024, 1, 15),
    ),
    DummyReview(
      orderId: "ORD002",
      rating: "4",
      review:
          "Good service overall. The work was done well, though there was a slight delay in arrival.",
      user: DummyUser(name: "Sarah Johnson"),
      createdAt: DateTime(2024, 1, 10),
    ),
    DummyReview(
      orderId: "ORD003",
      rating: "5",
      review:
          "Outstanding work! Very satisfied with the quality and professionalism. Will definitely use again.",
      user: DummyUser(name: "Mike Davis"),
      createdAt: DateTime(2024, 1, 8),
    ),
    DummyReview(
      orderId: "ORD004",
      rating: "4",
      review:
          "Great service and fair pricing. The technician was knowledgeable and friendly.",
      user: DummyUser(name: "Emily Wilson"),
      createdAt: DateTime(2024, 1, 5),
    ),
    DummyReview(
      orderId: "ORD005",
      rating: "3",
      review:
          "Average service. The job was completed but took longer than expected.",
      user: DummyUser(name: "Robert Brown"),
      createdAt: DateTime(2024, 1, 3),
    ),
    DummyReview(
      orderId: "ORD006",
      rating: "5",
      review:
          "Perfect service! Clean, efficient, and professional. Couldn't be happier with the results.",
      user: DummyUser(name: "Lisa Anderson"),
      createdAt: DateTime(2023, 12, 28),
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulate loading delay
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        isLoading = false;
      });
    });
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: isLoading
            ? const ReviewScreenShimmer()
            : dummyReviews.isEmpty
                ? const Center(child: Text("No reviews"))
                : Column(
                    children: [
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 100),
                        child: Container(
                          padding:
                              EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(
                                  Dimensions.RADIUS_LARGE)),
                          child: Row(
                            children: [
                              Text("$totalRating",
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
                                    itemCount: starData.length,
                                    itemBuilder: (context, index) {
                                      List<StarData> ratingCountList = [
                                        StarData(
                                            filledStars: 5,
                                            outlinedStars: 0,
                                            text: ratingCounts[5].toString()),
                                        StarData(
                                            filledStars: 4,
                                            outlinedStars: 1,
                                            text: ratingCounts[4].toString()),
                                        StarData(
                                            filledStars: 3,
                                            outlinedStars: 2,
                                            text: ratingCounts[3].toString()),
                                        StarData(
                                            filledStars: 2,
                                            outlinedStars: 3,
                                            text: ratingCounts[2].toString()),
                                        StarData(
                                            filledStars: 1,
                                            outlinedStars: 4,
                                            text: ratingCounts[1].toString()),
                                      ];
                                      return StarRowWidget(
                                          starData: ratingCountList[index]);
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
                      DummyReviewList(reviewList: dummyReviews)
                    ],
                  ),
      ),
    );
  }
}

class DummyReviewList extends StatelessWidget {
  const DummyReviewList({super.key, required this.reviewList});
  final String screenKey = "review-screen";
  final List<DummyReview> reviewList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: reviewList.length,
      itemBuilder: (context, index) {
        DummyReview review = reviewList[index];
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
                          "${review.createdAt.day}/${review.createdAt.month}/${review.createdAt.year}",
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
