import 'package:flutter/material.dart';
import '../consts/app_constants.dart';
import '../styles/app_text_styles.dart';
import '../widgets/chart_painter.dart';

/// ويدجت Analytics
/// يحتوي على معلومات التحليلات والرسم البياني
class AnalyticsWidget extends StatelessWidget {
  const AnalyticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppConstants.analyticsTitle,
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: AppConstants.mediumPadding),
        _buildAnalyticsContent(),
      ],
    );
  }

  /// بناء محتوى Analytics
  Widget _buildAnalyticsContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 2, child: _buildAnalyticsInfo()),
        const SizedBox(width: 12),
        Expanded(flex: 3, child: _buildChart()),
      ],
    );
  }

  /// بناء معلومات Analytics
  Widget _buildAnalyticsInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'profile viewer 1005',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        _buildDropdown(),
      ],
    );
  }

  /// بناء dropdown للفترة الزمنية
  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'last 30',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 4),
          Icon(Icons.keyboard_arrow_down, color: Colors.black87, size: 14),
        ],
      ),
    );
  }

  /// بناء الرسم البياني
  Widget _buildChart() {
    return Container(
      height: 70,
      alignment: Alignment.centerRight,
      child: CustomPaint(
        size: const Size(double.infinity, 70),
        painter: ChartPainter(),
      ),
    );
  }
}
