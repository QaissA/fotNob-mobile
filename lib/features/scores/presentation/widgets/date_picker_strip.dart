import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/utils/date_utils.dart';

class DatePickerStrip extends StatefulWidget {
  const DatePickerStrip({
    required this.selectedDate,
    required this.onDateSelected,
    super.key,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  @override
  State<DatePickerStrip> createState() => _DatePickerStripState();
}

class _DatePickerStripState extends State<DatePickerStrip> {
  late final ScrollController _scrollController;
  late final List<DateTime> _dates;
  late DateTime _localSelectedDate;
  late List<GlobalKey> _chipKeys;

  @override
  void initState() {
    super.initState();
    _dates = AppDateUtils.getDateRange();
    _localSelectedDate = widget.selectedDate;
    _chipKeys = List.generate(_dates.length, (_) => GlobalKey());
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
  }

  @override
  void didUpdateWidget(DatePickerStrip old) {
    super.didUpdateWidget(old);
    if (!_isSameDay(old.selectedDate, widget.selectedDate)) {
      setState(() => _localSelectedDate = widget.selectedDate);
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
    }
  }

  void _scrollToSelected() {
    final index = _dates.indexWhere((d) => _isSameDay(d, _localSelectedDate));
    if (index == -1) return;
    final ctx = _chipKeys[index].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      alignment: 0.5,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: Column(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pagePaddingH,
              vertical: AppSpacing.sm,
            ),
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: _dates.asMap().entries.map((entry) {
                final index = entry.key;
                final date = entry.value;
                final isSelected = _isSameDay(date, _localSelectedDate);
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _DateChip(
                    key: _chipKeys[index],
                    date: date,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() => _localSelectedDate = date);
                      WidgetsBinding.instance
                          .addPostFrameCallback((_) => _scrollToSelected());
                      widget.onDateSelected(date);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.outlineVariant.withValues(alpha: 0.1),
          ),
        ],
      ),
    );
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    super.key,
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;
    final dayLabel = isToday ? 'TODAY' : AppDateUtils.dayAbbr(date);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: const BoxConstraints(minWidth: AppSpacing.dateChipMinW),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              dayLabel,
              style: isSelected
                  ? AppTextStyles.dateDayLabelActive
                  : AppTextStyles.dateDayLabel,
            ),
            const SizedBox(height: 2),
            Text(
              date.day.toString(),
              style: isSelected
                  ? AppTextStyles.dateNumberActive
                  : AppTextStyles.dateNumber,
            ),
          ],
        ),
      ),
    );
  }
}
