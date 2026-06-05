import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final _cateController = Get.find<CategoryController>();
  final _oderFoodController = Get.find<OrderFoodController>();

  final showAvg = false.obs;
  final isLoading = false.obs;

  final List<Color> gradientColors = [
    TBrandColor.primary500,
    TBrandColor.primary600,
  ];

  final List<FlSpot> spots = [];
  final chartSpots = <FlSpot>[].obs;
  final averageY = 0.0.obs;
  final dynamicMaxY = 6.0.obs;
  final yAxisInterval = 1.0.obs;

  @override
  void onInit() {
    super.onInit();
    ever(_oderFoodController.orderFoodList, (_) => _processOrderData());
    _processOrderData();
  }

  void _processOrderData() {
    final orders = _oderFoodController.orderFoodList;
    if (orders.isEmpty) {
      chartSpots.value = [const FlSpot(0, 0)];
      return;
    }
    final Map<int, double> monthlySales = {};
    for (int i = 0; i < 12; i++) {
      monthlySales[i] = 0.0;
    }
    for (final order in orders) {
      final DateTime? date = order.createdAt;
      final double amount = double.parse(order.totalPrice.toStringAsFixed(2));
      if (date != null) {
        int monthIndex = date.month - 1;
        monthlySales[monthIndex] = (monthlySales[monthIndex] ?? 0.0) + amount;
      }
    }
    double totalSum = 0;
    double highestSale = 0;
    monthlySales.forEach((monthIndex, totalAmount) {
      spots.add(FlSpot(monthIndex.toDouble(), totalAmount));
      totalSum += totalAmount;
      if (totalAmount > highestSale) highestSale = totalAmount;
    });
    spots.sort((a, b) => a.x.compareTo(b.x));
    chartSpots.value = spots;
    averageY.value = totalSum / 12;
    if (highestSale > 0) {
      dynamicMaxY.value = highestSale * 1.2;
      yAxisInterval.value = dynamicMaxY.value / 5;
    } else {
      dynamicMaxY.value = 6.0;
      yAxisInterval.value = 1.0;
    }
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontWeight: FontWeight.bold, fontSize: 12);
    String text = switch (value.toInt()) {
      0 => 'JAN',
      2 => 'MAR',
      4 => 'MAY',
      6 => 'JUL',
      8 => 'SEP',
      10 => 'NOV',
      _ => '',
    };
    return SideTitleWidget(
      meta: meta,
      child: Text(text, style: style),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontWeight: FontWeight.bold, fontSize: 13);
    if (value == 0) return const SizedBox.shrink();
    String text;
    if (value >= 1000) {
      text = '${(value / 1000).toStringAsFixed(1)}K';
    } else {
      text = value.toStringAsFixed(0);
    }
    return SideTitleWidget(
      meta: meta,
      child: Text(text, style: style, textAlign: TextAlign.left),
    );
  }

  LineChartData mainData() {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        horizontalInterval: yAxisInterval.value,
        verticalInterval: 1,
        getDrawingHorizontalLine: (value) =>
            const FlLine(color: TBrandColor.primary300, strokeWidth: 1),
        getDrawingVerticalLine: (value) =>
            const FlLine(color: TBrandColor.primary300, strokeWidth: 1),
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: yAxisInterval.value,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 45,
          ),
        ),
      ),
      borderData: FlBorderData(show: true),
      minX: 0,
      maxX: 11,
      minY: 0,
      maxY: dynamicMaxY.value,
      lineBarsData: [
        LineChartBarData(
          spots: chartSpots,
          isCurved: true,
          gradient: LinearGradient(colors: gradientColors),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            color: TBrandColor.primary300,
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withValues(alpha: 0.3))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  LineChartData avgData() {
    final avgColor = ColorTween(
      begin: gradientColors[0],
      end: gradientColors[1],
    ).lerp(0.2)!;
    final List<FlSpot> avgSpots = List.generate(
      12,
      (index) => FlSpot(index.toDouble(), averageY.value),
    );
    return LineChartData(
      lineTouchData: const LineTouchData(enabled: false),
      gridData: FlGridData(
        show: true,
        drawHorizontalLine: true,
        verticalInterval: 1,
        horizontalInterval: yAxisInterval.value,
        getDrawingVerticalLine: (value) =>
            const FlLine(color: TBrandColor.primary300, strokeWidth: 1),
        getDrawingHorizontalLine: (value) =>
            const FlLine(color: TBrandColor.primary300, strokeWidth: 1),
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: bottomTitleWidgets,
            interval: 1,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 45,
            interval: yAxisInterval.value,
          ),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(show: true),
      minX: 0,
      maxX: 11,
      minY: 0,
      maxY: dynamicMaxY.value,
      lineBarsData: [
        LineChartBarData(
          spots: avgSpots,
          isCurved: false,
          gradient: LinearGradient(colors: [avgColor, avgColor]),
          barWidth: 4,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            color: TBrandColor.primary300,
            show: true,
            gradient: LinearGradient(
              colors: [
                avgColor.withValues(alpha: 0.1),
                avgColor.withValues(alpha: 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
