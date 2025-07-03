import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/reports/controllers/reports_controller.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/filter_sheet.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/report_row.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/reports_header.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/search_input.dart';

class ReportsPage extends StatelessWidget {
  ReportsPage({Key? key}) : super(key: key);

  final ReportsController ctrl = ReportsController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Raportlar', style: AppTextStyles.header),
            leading: const BackButton(color: Colors.white),
            centerTitle: true,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              IconButton(
                icon: SvgPicture.asset(
                  'assets/icons/ic_f.svg',
                  width: 24,
                  height: 24,
                ),
                onPressed: () => showFilterSheet(context),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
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
            const SizedBox(height: 12),

            Expanded(
              child: FadeInUp(
                duration: const Duration(milliseconds: 350),
                child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                  valueListenable: ctrl.filteredReports,
                  builder:
                      (_, reports, __) => ListView.separated(
                        itemCount: reports.length,
                        separatorBuilder:
                            (_, __) => const Divider(
                              color: AppColors.divider,
                              height: 16,
                              thickness: 1.5,
                            ),
                        itemBuilder: (_, i) => ReportRow(data: reports[i]),
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
