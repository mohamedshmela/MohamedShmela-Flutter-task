import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_legend_task/components/plans_components.dart/plan_card.dart';
import 'package:it_legend_task/components/plans_components.dart/ribbon_label.dart';
import 'package:it_legend_task/constants.dart';
import 'package:it_legend_task/cubit/plans_cubit.dart';
import 'package:it_legend_task/models/plans_models.dart/plan_details.dart';

const basic = 'أساسية';
const extra = 'أكسترا';
const plus = 'بلس';
const superPlan = 'سوبر';

const selectedPlansName = 'selectedPlan';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  //this method returns true if the plan is inside the plansList from the database and if not it returns false
  bool planSelected(List<Map<String, dynamic>> plansList, String plan) {
    List<String> selectedPlans = [];
    for (Map<String, dynamic> plan in plansList) {
      selectedPlans.add(plan[selectedPlansName]);
    }
    if (selectedPlans.contains(plan)) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final planCubit = context.read<PlansCubit>();
    double screenHorizontalMargin = 15;
    double screenVerticalMargin = 10;

    // if the plan is in the plansList, this method deletes it.
    //if it's not it will add it to the list.
    void toggleCheckBox(bool isSelected, String planName) {
      if (isSelected) {
        planCubit.deletePlan(planName);
      } else {
        planCubit.addPlan(planName);
      }
    }

    final lastContainerborderColor = const Color.fromRGBO(0, 0, 0, 0.05);
    final lastContainerColor = const Color.fromRGBO(247, 247, 247, 1);

    final acutePath = 'assets/icons/acute.svg';
    final globePath = 'assets/icons/globe.svg';
    final rocketIcon = Icons.rocket_outlined;
    final pushPinIcon = Icons.push_pin_outlined;
    final workspacePremiumIcon = Icons.workspace_premium_outlined;

    // each plan title and icon is combined in a PlanDetails object as it will be used several times.
    final expiryPlanDetail = PlanDetails.withSvg(
      title: 'صلاحية الأعلان 30 يوم',
      svgPath: acutePath,
    );

    final elevate3PlanDetail = PlanDetails.withIcon(
      title: 'رفع لأعلى القائمة كل 3 أيام',
      icon: rocketIcon,
    );

    final elevate2PlanDetail = PlanDetails.withIcon(
      title: 'رفع لأعلى القائمة كل 2 يوم',
      icon: rocketIcon,
    );

    final pinPlanDetail = PlanDetails.withIcon(
      title: 'تثبيت في مقاول صحي',
      subtitle: '( خلال ال 48 ساعة القادمة )',
      icon: pushPinIcon,
    );

    final pinGahraPlanDetail = PlanDetails.withIcon(
      title: 'تثبيت في مقاول صحي في',
      subtitle: 'الجهراء',
      subtitleColor: blackColor,
      icon: pushPinIcon,
    );

    final appearancePlanDetail = PlanDetails.withSvg(
      title: 'ظهور في كل محافظات مصر',
      svgPath: globePath,
    );

    final specialPlanDetail = PlanDetails.withIcon(
      title: 'أعلان مميز',
      icon: workspacePremiumIcon,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<PlansCubit, List<Map<String, dynamic>>>(
          builder: (context, plans) {
            return ListView(
              children: [
                Container(
                  margin: EdgeInsets.only(
                    right: screenHorizontalMargin,
                    left: screenHorizontalMargin,
                    top: screenVerticalMargin,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'أختر الباقات اللي تناسبك',
                        style: TextStyle(
                          fontSize: 24,
                          color: blackColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          Icons.chevron_right,
                          fontWeight: FontWeight.bold,
                        ),
                        color: blackColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  child: const Row(
                    children: [
                      Spacer(),
                      Text(
                        'أختار من باقات التمييز بل أسفل اللي تناسب أحتياجاتك',
                        style: TextStyle(
                          fontSize: 14,
                          color: greyColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  // every PlanCard have its name and with taht name we know whether it's chosen or not
                  //it has a list of planDetails
                  child: PlanCard(
                    planName: basic,
                    isSelected: planSelected(plans, basic),
                    planDetails: [expiryPlanDetail],
                    onTapCheckBox: (_) {
                      toggleCheckBox(planSelected(plans, basic), basic);
                    },
                  ),
                ),

                const SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  child: PlanCard(
                    isSelected: planSelected(plans, extra),
                    planName: extra,
                    onTapCheckBox: (_) {
                      toggleCheckBox(planSelected(plans, extra), extra);
                    },
                    views: 7,
                    planDetails: [
                      expiryPlanDetail,
                      elevate3PlanDetail,
                      pinPlanDetail,
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  child: PlanCard(
                    isSelected: planSelected(plans, plus),
                    planName: plus,
                    onTapCheckBox: (_) {
                      toggleCheckBox(planSelected(plans, plus), plus);
                    },
                    views: 18,
                    planDetails: [
                      expiryPlanDetail,
                      elevate2PlanDetail,
                      pinPlanDetail,
                      appearancePlanDetail,
                      specialPlanDetail,
                      pinGahraPlanDetail,
                      pinPlanDetail,
                    ],
                    ribbonLabel: const RibbonLabel(
                      text: 'أفضل قيمة مقابل سعر',
                      height: 31,
                      width: 165,
                      paddingRight: 5,
                      paddingLeft: 10,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  child: PlanCard(
                    isSelected: planSelected(plans, superPlan),
                    planName: superPlan,
                    onTapCheckBox: (_) {
                      toggleCheckBox(planSelected(plans, superPlan), superPlan);
                    },
                    views: 24,
                    ribbonLabel: const RibbonLabel(
                      text: 'أعلى مشاهدات',
                      height: 31,
                      width: 110,
                      paddingLeft: 20,
                    ),
                    planDetails: [
                      expiryPlanDetail,
                      elevate2PlanDetail,
                      pinPlanDetail,
                      appearancePlanDetail,
                      specialPlanDetail,
                      pinGahraPlanDetail,
                      pinPlanDetail,
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenHorizontalMargin,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: lastContainerColor,
                    border: Border.all(color: lastContainerborderColor),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'باقات مخصصة لك',
                        style: TextStyle(
                          color: blackColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'تواصل معنا لاختيار الباقة المناسبة لك',
                        style: TextStyle(color: blackColor, fontSize: 14),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'فريق المبيعات',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: blueColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 120),
                const Divider(color: borderColor),
                Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: blueColor),
                    label: const Text(
                      'التالي',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.bold,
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
