import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DatePickerDesign extends StatefulWidget {
  final void Function(DateTime start, DateTime end)? onRangeSelected;
  const DatePickerDesign({Key? key, this.onRangeSelected}) : super(key: key);

  @override
  _DatePickerDesignState createState() => _DatePickerDesignState();
}

class _DatePickerDesignState extends State<DatePickerDesign> {
  DateTime _displayedMonth = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  void _prevMonth() {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month - 1,
      );
      _rangeStart = _rangeEnd = null;
    });
  }

  void _nextMonth() {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + 1,
      );
      _rangeStart = _rangeEnd = null;
    });
  }

  void _onDayTap(DateTime day) {
    setState(() {
      if (_rangeStart == null || (_rangeStart != null && _rangeEnd != null)) {
        _rangeStart = day;
        _rangeEnd = null;
      } else {
        if (day.isBefore(_rangeStart!)) {
          _rangeEnd = _rangeStart;
          _rangeStart = day;
        } else {
          _rangeEnd = day;
        }
        if (_rangeStart != null &&
            _rangeEnd != null &&
            widget.onRangeSelected != null) {
          widget.onRangeSelected!(_rangeStart!, _rangeEnd!);
        }
      }
    });
  }

  bool _isSameDate(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<String> weekDays = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Pzr'];

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final daysInMonth = DateUtils.getDaysInMonth(
      _displayedMonth.year,
      _displayedMonth.month,
    );
    final startOffset = firstDay.weekday % 7;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Center(
        child: Container(
          width: 320.w,
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.r),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x317990AD),
                blurRadius: 58.r,
                offset: Offset(0, 6.h),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _prevMonth,
                        child: Icon(
                          Icons.chevron_left,
                          color: Color(0xFF202860),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          '${_monthName(_displayedMonth.month)} ${_displayedMonth.year}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF0A1629),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _nextMonth,
                        child: Icon(
                          Icons.chevron_right,
                          color: Color(0xFF202860),
                        ),
                      ),
                    ],
                  ),
                ),

                // Weekdays
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:
                        weekDays.map((d) {
                          return Container(
                            width: 40.w,
                            height: 28.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFFF4F9FD),
                              borderRadius: BorderRadius.circular(7.r),
                            ),
                            child: Text(
                              d,
                              style: TextStyle(
                                color: Color(0xFF7D8592),
                                fontSize: 14.sp,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),

                SizedBox(height: 8.h),

                // Day Grid
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: List.generate(42, (i) {
                      final dayNum = i - startOffset + 1;
                      final inMonth = dayNum >= 1 && dayNum <= daysInMonth;
                      DateTime? current =
                          inMonth
                              ? DateTime(
                                _displayedMonth.year,
                                _displayedMonth.month,
                                dayNum,
                              )
                              : null;

                      bool isStart =
                          current != null &&
                          _rangeStart != null &&
                          _isSameDate(current, _rangeStart!);
                      bool isEnd =
                          current != null &&
                          _rangeEnd != null &&
                          _isSameDate(current, _rangeEnd!);
                      bool inRange =
                          current != null &&
                          _rangeStart != null &&
                          _rangeEnd != null &&
                          current.isAfter(_rangeStart!) &&
                          current.isBefore(_rangeEnd!);

                      Color bg = Colors.transparent;
                      Color txt =
                          inMonth ? Color(0xFF202860) : Color(0x4D364287);

                      if (isStart || isEnd) {
                        bg = Color(0xFFB3A3F5);
                        txt = Colors.white;
                      } else if (inRange) {
                        bg = Color(0xFFB3A3F5).withOpacity(0.4);
                        txt = Colors.white;
                      }

                      return GestureDetector(
                        onTap: inMonth ? () => _onDayTap(current!) : null,
                        child: Container(
                          width: 40.w,
                          height: 40.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.horizontal(
                              left:
                                  isStart ? Radius.circular(14.r) : Radius.zero,
                              right:
                                  isEnd ? Radius.circular(14.r) : Radius.zero,
                            ),
                          ),
                          child: Text(
                            inMonth ? '$dayNum' : '',
                            style: TextStyle(color: txt, fontSize: 14.sp),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _monthName(int m) {
    const names = [
      'Ocak',
      'Şubat',
      'Mart',
      'Nisan',
      'Mayıs',
      'Haziran',
      'Temmuz',
      'Ağustos',
      'Eylül',
      'Ekim',
      'Kasım',
      'Aralık',
    ];
    return names[m - 1];
  }
}

/// ✅ لعرض الـ Dialog بخلفية غير شفافة كلياً
void showDatePickerDialog(
  BuildContext context, {
  void Function(DateTime, DateTime)? onRangeSelected,
}) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.3), // ← هنا نعدل الخلفية
    builder: (_) => DatePickerDesign(onRangeSelected: onRangeSelected),
  );
}
