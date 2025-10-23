import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:it_legend_task/components/offers_components/ad_card.dart';
import 'package:it_legend_task/components/offers_components/category_button.dart';
import 'package:it_legend_task/components/offers_components/navigation_bar_item.dart';
import 'package:it_legend_task/components/offers_components/news_banner.dart';
import 'package:it_legend_task/components/offers_components/sub_category_card.dart';
import 'package:it_legend_task/constants.dart';
import 'package:it_legend_task/cubit/products_cubit.dart';
import 'package:it_legend_task/screens/filters_screen.dart';
import 'package:it_legend_task/screens/plans_screen.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  int activeCategoryIndex = 0;
  int navigationBarIndex = 4;
  String indexName = 'productIndex';
  String isLikedName = 'isLiked';
  String inCartName = 'inCart';
  List<String> categories = ['كل العروض', 'ملابس', 'اكسسوارات', 'الكترونيات'];

  List<Map<String, String>> subCategories = [
    {'title': 'موضة رجالي', 'image': 'assets/images/man.png'},
    {'title': 'ساعات', 'image': 'assets/images/watch.png'},
    {'title': 'موبايلات', 'image': 'assets/images/phone.png'},
    {'title': 'منتجات تجميل', 'image': 'assets/images/accessory.png'},
    {'title': 'فلل', 'image': 'assets/images/home.jpg'},
  ];

  // this method is responsible for returning the item for that selected index
  Map<String, dynamic>? checkItem(
    int index,
    List<Map<String, dynamic>> dbList,
  ) {
    for (var item in dbList) {
      if (item[indexName] == index) {
        return item;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final productCubit = context.read<ProductsCubit>();

    const double screenVerticalMargin = 40;
    const double screenHorizontalMargin = 0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(
            vertical: screenVerticalMargin,
            horizontal: screenHorizontalMargin,
          ),
          child: ListView(
            children: [
              const SizedBox(height: 30),
              Row(
                children: [
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (ctx) => const FiltersScreen(),
                        ),
                      );
                    },
                    label: const Text(
                      'الكل',
                      style: TextStyle(
                        color: lightGreyColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: lightGreyColor,
                      fontWeight: FontWeight.w900,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'أستكشف العروض',
                    style: TextStyle(
                      color: blackColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(width: 12),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  reverse: true,
                  itemBuilder: (ctx, index) {
                    return CategoryButton(
                      onPressed: () {
                        setState(() {
                          activeCategoryIndex = index;
                        });
                      },
                      isActive: activeCategoryIndex == index,
                      text: categories[index],
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  itemCount: subCategories.length,
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemBuilder: (ctx, index) {
                    return SubCategoryCard(
                      title: subCategories[index]['title']!,
                      image: subCategories[index]['image']!,
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const NewsBanner(),
              const SizedBox(height: 20),
              BlocBuilder<ProductsCubit, List<Map<String, dynamic>>>(
                builder: (context, dbList) {
                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          mainAxisExtent: 435,
                        ),

                    itemCount: adCardsList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemBuilder: (ctx, index) {
                      return AdCard(
                        title: adCardsList[index]['title']!,
                        image: adCardsList[index]['image']!,
                        // getting the isLiked and inCart properties for the item using its index
                        isLiked: checkItem(index, dbList) == null
                            ? false
                            : checkItem(index, dbList)![isLikedName] == 1,
                        inCart: checkItem(index, dbList) == null
                            ? false
                            : checkItem(index, dbList)![inCartName] == 1,

                        onTapCart: () {
                          productCubit.updateProductsState(
                            index,
                            inCartName,
                            checkItem(index, dbList)![inCartName] ==
                                0, // if the current value is 0 so I need the new value to be 1 (true)
                          );
                        },

                        onTapLike: () {
                          productCubit.updateProductsState(
                            index,
                            isLikedName,
                            checkItem(index, dbList)![isLikedName] ==
                                0, // if the current value is 0 so I need the new value to be 1 (true)
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black, width: 0.5)),
        ),
        child: NavigationBar(
          onDestinationSelected: (index) {
            setState(() {
              navigationBarIndex = index;
              if (index == 0) {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (ctx) => const PlansScreen()),
                );
                navigationBarIndex = 4;
              }
            });
          },
          selectedIndex: navigationBarIndex,
          indicatorColor: Colors.transparent,
          //the UnderlineInputBorder didn't work as the line was between the icon and the label
          // we need it to be under both of them.

          // indicatorShape: UnderlineInputBorder(
          //   borderRadius: BorderRadius.circular(5),
          // ),
          indicatorShape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(5),
          ),
          backgroundColor: Colors.transparent,

          destinations: [
            NavigationBarItem(
              isSelected: navigationBarIndex == 0,
              iconPath: 'assets/icons/profile.svg',
              label: 'حسابي',
            ),
            NavigationBarItem(
              isSelected: navigationBarIndex == 1,
              iconPath: 'assets/icons/dataset.svg',
              label: 'أعلاناتي',
            ),
            NavigationBarItem(
              isSelected: navigationBarIndex == 2,
              iconPath: 'assets/icons/add_box.svg',
              label: 'اضف أعلان',
              color: const Color.fromRGBO(0, 98, 226, 1),
            ),
            NavigationBarItem(
              isSelected: navigationBarIndex == 3,
              iconPath: 'assets/icons/chat.svg',
              label: 'محادثة',
            ),
            NavigationBarItem(
              isSelected: navigationBarIndex == 4,
              iconPath: 'assets/icons/home.svg',
              label: 'الرئيسية',
            ),
          ],
        ),
      ),
    );
  }
}
