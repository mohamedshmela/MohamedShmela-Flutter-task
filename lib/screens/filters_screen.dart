import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_legend_task/components/filters_components/selection_chip.dart';
import 'package:it_legend_task/constants.dart';
import 'package:it_legend_task/cubit/filters_cubit.dart';

// Strings that will be used several times (to avoid typos).
const kindName = 'kind';
const roomsNumName = 'roomsNum';
const paymentName = 'payment';
const statusName = 'status';

const all = 'الكل';
const twin = 'توين هاوس';
const villa = 'فيلا منفصلة';
const town = 'تاون هاوس';

const twoRooms = 'غرفتين';
const threeRooms = '3 غرف';
const fourRooms = '4 غرف';
const fiveRooms = '5 غرف+';

const any = 'أي';
const installment = 'تقسيط';
const cash = 'كاش';

const done = 'جاهز';
const pending = 'قيد الأنشاء';

const defaultFilters = {
  kindName: all,
  roomsNumName: fiveRooms,
  paymentName: cash,
  statusName: done,
};

class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  final List<String> typesData = const [all, twin, villa, town];

  final List<String> roomsData = const [
    fourRooms,
    fiveRooms,
    all,
    twoRooms,
    threeRooms,
  ];

  final List<String> paymentData = const [any, installment, cash];

  final List<String> statusData = const [any, done, pending];

  @override
  Widget build(BuildContext context) {
    final filterCubit = context.read<FiltersCubit>();
    // when the user presses on one chip it is added to the filters list as the chosen filter for that specific key
    void updateData(String key, String filterName) {
      filterCubit.updateFilter(key, filterName);
    }

    //looping through defaultFilters to add their values as the chosen filters
    void loadDefaultFilters() {
      final length = defaultFilters.length;
      for (int i = 0; i < length; i++) {
        final key = defaultFilters.keys.toList()[i];
        final filterName = defaultFilters.values.toList()[i];
        filterCubit.updateFilter(key, filterName);
      }
    }

    const double horizontalMargin = 15;
    const double distanceBetweenWidgets = 20;
    const double distanceInsideWidgets = 10;

    Padding subtitle(String text) {
      return Padding(
        padding: const EdgeInsets.only(right: horizontalMargin),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: lightGreyColor,
            fontWeight: FontWeight.bold,
          ),
          textDirection: TextDirection.rtl,
        ),
      );
    }

    Directionality priceTextField({String? label}) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: TextField(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(
              color: greyColor,
              fontSize: 14,

              fontWeight: FontWeight.bold,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: borderColor, width: 2),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<FiltersCubit, List<Map<String, dynamic>>>(
          builder: (context, filtersList) {
            // database will always hold only one row
            // when the app runs for the first time the filtersList is empty as getting data needs time
            final filtersMap = filtersList.isEmpty
                ? defaultFilters
                : filtersList[0];

            return ListView(
              children: [
                const SizedBox(height: 15),
                Row(
                  children: [
                    TextButton(
                      onPressed: loadDefaultFilters,
                      child: const Text(
                        'رجوع للأفتراضي',
                        style: TextStyle(
                          color: blueColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'فلترة',
                      style: TextStyle(
                        color: blackColor,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      color: blackColor,
                    ),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('الفئة'),
                const SizedBox(height: distanceBetweenWidgets),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'تغيير',
                        style: TextStyle(
                          fontSize: 16,
                          color: darkBlueColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Column(
                      children: [
                        Text(
                          'عقارات',
                          style: TextStyle(
                            fontSize: 16,
                            color: blackColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'فلل للبيع',
                          style: TextStyle(fontSize: 13, color: greyColor),
                        ),
                      ],
                    ),
                    const SizedBox(width: distanceInsideWidgets),
                    const Icon(
                      Icons.real_estate_agent,
                      color: orangeColor,
                      size: 25,
                    ),
                    const SizedBox(width: horizontalMargin),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                const Divider(color: borderColor),
                const SizedBox(height: distanceInsideWidgets),
                const Row(
                  children: [
                    SizedBox(width: horizontalMargin),
                    Icon(Icons.chevron_left, size: 25, color: blackColor),
                    Spacer(),
                    Column(
                      children: [
                        Text(
                          'الموقع',
                          style: TextStyle(
                            fontSize: 16,
                            color: blackColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'مصر',
                          style: TextStyle(fontSize: 13, color: greyColor),
                        ),
                      ],
                    ),
                    SizedBox(width: distanceInsideWidgets),
                    Icon(
                      Icons.location_on_outlined,
                      color: blackColor,
                      size: 25,
                    ),
                    SizedBox(width: horizontalMargin),
                  ],
                ),
                const SizedBox(height: distanceInsideWidgets),
                const Divider(color: borderColor),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('الأقساط الشهرية'),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  children: [
                    const SizedBox(width: horizontalMargin),
                    Expanded(child: priceTextField()),
                    const SizedBox(width: horizontalMargin),
                    Expanded(child: priceTextField()),
                    const SizedBox(width: horizontalMargin),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('النوع'),
                const SizedBox(height: distanceInsideWidgets),

                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const SizedBox(width: horizontalMargin),
                    SelectionChip(
                      //getting the name of the filter from the typesData list to avoid typos
                      text: typesData[0],
                      isSelected: typesData[0] == filtersMap[kindName],
                      onTap: () {
                        updateData(kindName, typesData[0]);
                      },
                    ),
                    SelectionChip(
                      text: typesData[1],
                      isSelected: typesData[1] == filtersMap[kindName],
                      onTap: () {
                        updateData(kindName, typesData[1]);
                      },
                    ),
                    SelectionChip(
                      text: typesData[2],
                      isSelected: typesData[2] == filtersMap[kindName],
                      onTap: () {
                        updateData(kindName, typesData[2]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const SizedBox(width: horizontalMargin),
                    SelectionChip(
                      text: typesData[3],
                      isSelected: typesData[3] == filtersMap[kindName],
                      onTap: () {
                        updateData(kindName, typesData[3]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('عدد الغرف'),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const SizedBox(width: horizontalMargin),
                    SelectionChip(
                      text: roomsData[0],
                      isSelected: roomsData[0] == filtersMap[roomsNumName],
                      onTap: () {
                        updateData(roomsNumName, roomsData[0]);
                      },
                    ),
                    SelectionChip(
                      text: roomsData[1],
                      isSelected: roomsData[1] == filtersMap[roomsNumName],
                      onTap: () {
                        updateData(roomsNumName, roomsData[1]);
                      },
                    ),
                    SelectionChip(
                      text: roomsData[2],
                      isSelected: roomsData[2] == filtersMap[roomsNumName],
                      onTap: () {
                        updateData(roomsNumName, roomsData[2]);
                      },
                    ),
                    SelectionChip(
                      text: roomsData[3],
                      isSelected: roomsData[3] == filtersMap[roomsNumName],
                      onTap: () {
                        updateData(roomsNumName, roomsData[3]);
                      },
                    ),
                    SelectionChip(
                      text: roomsData[4],
                      isSelected: roomsData[4] == filtersMap[roomsNumName],
                      onTap: () {
                        updateData(roomsNumName, roomsData[4]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('السعر'),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const SizedBox(width: horizontalMargin),
                    Expanded(child: priceTextField(label: 'أقل سعر')),
                    const SizedBox(width: horizontalMargin),
                    Expanded(child: priceTextField(label: 'أقصى سعر')),
                    const SizedBox(width: horizontalMargin),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('طريقة الدفع'),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const SizedBox(width: horizontalMargin),
                    SelectionChip(
                      text: paymentData[0],
                      isSelected: paymentData[0] == filtersMap[paymentName],
                      onTap: () {
                        updateData(paymentName, paymentData[0]);
                      },
                    ),
                    SelectionChip(
                      text: paymentData[1],
                      isSelected: paymentData[1] == filtersMap[paymentName],
                      onTap: () {
                        updateData(paymentName, paymentData[1]);
                      },
                    ),
                    SelectionChip(
                      text: paymentData[2],
                      isSelected: paymentData[2] == filtersMap[paymentName],
                      onTap: () {
                        updateData(paymentName, paymentData[2]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets),
                subtitle('حالة العقار'),
                const SizedBox(height: distanceInsideWidgets),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    SelectionChip(
                      text: statusData[0],
                      isSelected: statusData[0] == filtersMap[statusName],
                      onTap: () {
                        updateData(statusName, statusData[0]);
                      },
                    ),
                    SelectionChip(
                      text: statusData[1],
                      isSelected: statusData[1] == filtersMap[statusName],
                      onTap: () {
                        updateData(statusName, statusData[1]);
                      },
                    ),
                    SelectionChip(
                      text: statusData[2],
                      isSelected: statusData[2] == filtersMap[statusName],
                      onTap: () {
                        updateData(statusName, statusData[2]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: distanceBetweenWidgets * 4),
                Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: blueColor),
                    child: const Text(
                      'شاهد 10,000+ نتائج',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
