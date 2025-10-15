import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/bottom_sheet.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_details_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_inner_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/filter_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class RestCategoryScreen extends StatefulWidget {
  const RestCategoryScreen({super.key});

  @override
  State<RestCategoryScreen> createState() => _RestCategoryScreenState();
}

class _RestCategoryScreenState extends State<RestCategoryScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch categories when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryBloc>().add(
            const CategoryEvent.getCategoriesByVendor(),
          );
    });
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: CardContainer(
            margin: EdgeInsets.only(
              right: Dimensions.PADDING_SIZE_DEFAULT,
              left: Dimensions.PADDING_SIZE_DEFAULT,
              bottom: Dimensions.PADDING_SIZE_DEFAULT,
            ),
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE - 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 120, height: 16, color: Colors.white),
                Container(width: 24, height: 24, color: Colors.white),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String errorMessage) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                context.read<CategoryBloc>().add(
                      const CategoryEvent.getCategoriesByVendor(),
                    );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lightGreen,
                foregroundColor: Colors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Images.noData,
              height: 120,
            ),
            const SizedBox(height: 24),
            Text(
              'No Categories Available',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'There are no categories available for this service.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(CategoryModel category) {
    return GestureDetector(
      onTap: () {
        CustomNavigator.navigate(RestaurantItemListScreen(
          catId: category.id.toString(),
          catName: category.displayTitle,
        ));
        print('Selected category: ${category.displayTitle}');
      },
      child: CardContainer(
        margin: EdgeInsets.only(
          right: Dimensions.PADDING_SIZE_DEFAULT,
          left: Dimensions.PADDING_SIZE_DEFAULT,
          bottom: Dimensions.PADDING_SIZE_DEFAULT,
        ),
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE - 2),
        radius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
        color: Theme.of(context).cardColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.displayTitle!,
                    style: poppinsMedium600.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeDefault,
                    ),
                  ),
                  if (category.minCartValue! > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Min Cart Value: ₹${category.minCartValue}',
                      style: poppinsRegular.copyWith(
                        color: Colors.grey[600],
                        fontSize: Dimensions.fontSizeSmall,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Row(
              children: [
                if (!category.isActive)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Inactive',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                SvgPicture.asset(Images.arrowangle),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Categories",
      ),
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          // Loading state
          if (state.isLoading) {
            return SingleChildScrollView(
              child: _buildShimmerLoading(),
            );
          }

          // Error state
          if (state.hasError) {
            return _buildErrorState(
                state.errorMessage ?? 'Unknown error occurred');
          }

          // Empty state
          if (state.isEmpty) {
            return _buildEmptyState();
          }

          // Success state with data
          return RefreshIndicator(
            onRefresh: () async {
              context.read<CategoryBloc>().add(
                    const CategoryEvent.getCategoriesByVendor(),
                  );
            },
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterCard(
                          title: "Recommended",
                          onTap: () {
                            CustomNavigator.navigate(
                                const RestaurantItemListScreen(
                              isRecommended: true,
                              catName: "Recommended",
                            ));
                          },
                        ),
                        FilterCard(
                          title: "Special Offer",
                          onTap: () {
                            CustomNavigator.navigate(
                                const RestaurantItemListScreen(
                              isSpecialOffer: true,
                              catName: "Special Offer",
                            ));
                          },
                        ),
                        FilterCard(
                          title: "Most Booked",
                          onTap: () {
                            CustomNavigator.navigate(
                                const RestaurantItemListScreen(
                              isMostBooked: true,
                              catName: "Most Booked",
                            ));
                          },
                        ),
                      ],
                    ),
                  ),

                  // Show parent categories first
                  if (state.activeParentCategories.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Main Categories',
                          style: poppinsBold.copyWith(
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    ...state.activeParentCategories
                        .map((category) => _buildCategoryItem(category)),
                  ],

                  // Show child categories if any
                  if (state.activeChildCategories.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Subcategories',
                          style: poppinsBold.copyWith(
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    ...state.activeChildCategories
                        .map((category) => _buildCategoryItem(category)),
                  ],

          
                  if (state.activeParentCategories.isEmpty &&
                      state.activeChildCategories.isEmpty) ...[
                    ...state.activeCategories
                        .map((category) => _buildCategoryItem(category)),
                  ],

        
                  const SizedBox(height: 100),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        transparent: true,
        buttonText: "+ Add New Category",
        height: 60,
        margin: const EdgeInsets.all(16),
        onPressed: () => showCategoryBottomSheet(context, height: 300),
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }

// Usage function
  void showCategoryBottomSheet(BuildContext context, {double? height}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CategoryBottomSheet(heights: height),
    );
  }
}
