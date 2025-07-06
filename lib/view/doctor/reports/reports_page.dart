import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/reports/controllers/reports_controller.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/filter_sheet.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/report_row.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/reports_header.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/search_input.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReportsPage extends StatelessWidget {
  ReportsPage({Key? key}) : super(key: key);

  final ReportsController ctrl = ReportsController();
  static const double _cardHeight = 160.0;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      body: Stack(
        children: [
          // 1) Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFA399FD), Color(0xFFCBC5FE)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 2) Header
          Positioned(
            top: topPadding + 12,
            left: 16,
            right: 16,
            child: FadeInDown(
              duration: const Duration(milliseconds: 200),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Spacer(),
                  Text(
                    'Raportlar',
                    style: AppTextStyles.header.copyWith(color: Colors.white),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => showFilterSheet(context),
                    child: SvgPicture.asset(
                      'assets/icons/ic_f.svg',
                      width: 22,
                      height: 22,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3) Draggable content
          DraggableScrollableSheet(
            initialChildSize: 0.80,
            minChildSize: 0.80,
            maxChildSize: 1.0,
            builder: (_, scrollController) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // 3a) Sheet background
                  Positioned.fill(
                    top: 80,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(44),
                      ),
                      child: Container(color: AppColors.background),
                    ),
                  ),

                  // 3b) Summary card
                  Positioned(
                    top: 0,
                    left: 9,
                    right: 9,
                    height: _cardHeight,
                    child: FadeInUp(
                      duration: const Duration(milliseconds: 250),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 24,
                        ),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x0D000000),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildRow('Gelir', '88.500', AppColors.primary),
                            _buildRow('Gider', '88.500', AppColors.error),
                            _buildRow('Toplam', '88.500', AppColors.primary),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // 3c) Content list
                  Positioned.fill(
                    top: _cardHeight + 16,
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                      children: [
                        FadeInUp(
                          duration: const Duration(milliseconds: 250),
                          child: SearchInput(ctrl: ctrl),
                        ),
                        const SizedBox(height: 24),
                        FadeInUp(
                          duration: const Duration(milliseconds: 300),
                          child: const ReportsHeader(),
                        ),
                        const SizedBox(height: 10),
                        FadeInUp(
                          duration: const Duration(milliseconds: 350),
                          child: ValueListenableBuilder<
                            List<Map<String, dynamic>>
                          >(
                            valueListenable: ctrl.filteredReports,
                            builder:
                                (_, reports, __) => Column(
                                  children: List.generate(
                                    reports.length * 2 - 1,
                                    (i) {
                                      if (i.isEven) {
                                        return ReportRow(data: reports[i ~/ 2]);
                                      } else {
                                        return const Divider(
                                          color: AppColors.divider,
                                          height: 16,
                                          thickness: 1.5,
                                        );
                                      }
                                    },
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, Color bgColor) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          width: 98,
          height: 31.66,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(8),
              topLeft: Radius.circular(8),
            ),
          ),
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
