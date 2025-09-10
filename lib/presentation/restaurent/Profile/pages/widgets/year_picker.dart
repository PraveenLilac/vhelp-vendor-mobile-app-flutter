import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class YearPickerWidget2 extends StatefulWidget {
  final Function(int) onYearSelected;

  YearPickerWidget2({required this.onYearSelected});

  @override
  State<YearPickerWidget2> createState() => _YearPickerWidget2State();
}

class _YearPickerWidget2State extends State<YearPickerWidget2> {
  late List<int> years;
  late PageController pageController;
  int selectedYear = DateTime.now().year;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Generate years from 1950 to current year
    years = List.generate(DateTime.now().year - 1949, (index) => 1950 + index);

    currentPage = (years.indexOf(selectedYear) / 9).floor();
    pageController = PageController(initialPage: currentPage);
  }

  void slideToPage(int pageIndex) {
    pageController.animateToPage(
      pageIndex,
      duration: Duration(milliseconds: 300),
      curve: Curves.ease,
    );
    setState(() => currentPage = pageIndex);
  }

  void updateCurrentYear(int pageIndex) {
    setState(() {
      currentPage = pageIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalPages = (years.length / 9).ceil();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: -100,
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor,
              ),
              child: Icon(Icons.close), // Replace with SvgPicture if needed
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xff393048),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              height: 50,
              child: Center(
                child: Text(
                  "Select Year",
                  style: TextStyle(
                    color: Theme.of(context).cardColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(16.0),
              height: 270,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (currentPage > 0) {
                            slideToPage(currentPage - 1);
                          }
                        },
                        child: Icon(Icons.arrow_left),
                      ),
                      Text(
                        selectedYear.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff393048),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (currentPage < totalPages - 1) {
                            slideToPage(currentPage + 1);
                          }
                        },
                        child: Icon(Icons.arrow_right),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    child: PageView.builder(
                      controller: pageController,
                      itemCount: totalPages,
                      onPageChanged: updateCurrentYear,
                      itemBuilder: (context, pageIndex) {
                        final startIndex = pageIndex * 9;
                        final endIndex = (startIndex + 9 < years.length)
                            ? startIndex + 9
                            : years.length;
                        final pageYears = years.sublist(startIndex, endIndex);

                        return GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 2,
                            mainAxisSpacing: 5,
                            crossAxisSpacing: 5,
                          ),
                          itemCount: pageYears.length,
                          itemBuilder: (context, index) {
                            final year = pageYears[index];
                            final isCurrentYear =
                                year == DateTime.now().year;
                            final isSelected = year == selectedYear;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedYear = year;
                                });
                                widget.onYearSelected(year);
                              },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Theme.of(context).secondaryHeaderColor
                                      : isCurrentYear
                                          ? Colors.grey.shade300
                                          : Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  year.toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isSelected
                                        ? Theme.of(context).cardColor
                                        : Colors.black87,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Save"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
