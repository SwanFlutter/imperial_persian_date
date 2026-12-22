import 'package:imperial_persian_date/imperial_persian_date.dart';
import 'package:material_ui/material_ui.dart';

Future<ImperialPersianDate?> showImperialPersianDatePicker({
  required BuildContext context,
  required ImperialPersianDate initialDate,
}) {
  return showDialog<ImperialPersianDate>(
    context: context,
    builder: (context) =>
        _ImperialPersianDatePickerDialog(initialDate: initialDate),
  );
}

class _ImperialPersianDatePickerDialog extends StatefulWidget {
  final ImperialPersianDate initialDate;

  const _ImperialPersianDatePickerDialog({required this.initialDate});

  @override
  State<_ImperialPersianDatePickerDialog> createState() =>
      _ImperialPersianDatePickerDialogState();
}

class _ImperialPersianDatePickerDialogState
    extends State<_ImperialPersianDatePickerDialog> {
  late ImperialPersianDate _selectedDate;
  late ImperialPersianDate _visibleMonth;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _visibleMonth = ImperialPersianDate(
      widget.initialDate.year,
      widget.initialDate.month,
      1,
    );
  }

  void _changeMonth(int offset) {
    setState(() {
      _visibleMonth = _visibleMonth.addMonths(offset);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final firstWeekday = ImperialPersianDate(
      _visibleMonth.year,
      _visibleMonth.month,
      1,
    ).weekDay;
    final daysInMonth = _visibleMonth.monthLength;
    const weekdays = ['ش', 'ی', 'د', 'س', 'چ', 'پ', 'ج'];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        child: SizedBox(
          width: 320,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'انتخاب تاریخ شاهنشاهی',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _changeMonth(-1),
                      icon: const Icon(Icons.chevron_right),
                      tooltip: 'ماه قبل',
                    ),
                    Expanded(
                      child: Text(
                        '${_visibleMonth.monthName} ${_visibleMonth.year}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    IconButton(
                      onPressed: () => _changeMonth(1),
                      icon: const Icon(Icons.chevron_left),
                      tooltip: 'ماه بعد',
                    ),
                  ],
                ),
                Row(
                  children: [
                    for (final weekday in weekdays)
                      Expanded(child: Center(child: Text(weekday))),
                  ],
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: firstWeekday + daysInMonth,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final day = index - firstWeekday + 1;
                    if (day < 1 || day > daysInMonth) {
                      return const SizedBox.shrink();
                    }
                    final isSelected =
                        _selectedDate.year == _visibleMonth.year &&
                        _selectedDate.month == _visibleMonth.month &&
                        _selectedDate.day == day;

                    return Padding(
                      padding: const EdgeInsets.all(2),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          setState(() {
                            _selectedDate = ImperialPersianDate(
                              _visibleMonth.year,
                              _visibleMonth.month,
                              day,
                            );
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colorScheme.primary
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '$day',
                              style: TextStyle(
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('لغو'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(_selectedDate),
                      child: const Text('تأیید'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
