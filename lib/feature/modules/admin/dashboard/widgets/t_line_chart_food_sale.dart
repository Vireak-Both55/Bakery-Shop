import 'package:bakery_shop/feature/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TLineChartFoodSale extends StatelessWidget {
  TLineChartFoodSale({super.key});
  final dashboardController = Get.find<DashboardController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final showAvg = dashboardController.showAvg.value;
      final avgData = dashboardController.avgData();
      final mainData = dashboardController.mainData();
      return Stack(
        children: [
          AspectRatio(
            aspectRatio: 1.3,
            child: Padding(
              padding: const EdgeInsets.only(
                right: 18,
                left: 12,
                top: 24,
                bottom: 12,
              ),
              child: LineChart(
                showAvg ? avgData : mainData,
                duration: const Duration(milliseconds: 250),
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: SizedBox(
              width: 60,
              height: 34,
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: showAvg
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  dashboardController.showAvg.value =
                      !dashboardController.showAvg.value;
                },
                child: Text(
                  'avg',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: showAvg
                        ? Colors.white.withValues(alpha: 0.5)
                        : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
