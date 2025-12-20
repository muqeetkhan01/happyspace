import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class DateTimeSelectorPage extends StatefulWidget {
  const DateTimeSelectorPage({super.key});

  @override
  _DateTimeSelectorPageState createState() => _DateTimeSelectorPageState();
}

class _DateTimeSelectorPageState extends State<DateTimeSelectorPage> {
  DateTime selectedDate = DateTime.now();
  String? selectedTime;
  late DateTime monthStartDate;
  late List<String> timeSlots;

  @override
  void initState() {
    super.initState();
    monthStartDate = DateTime(DateTime.now().year, DateTime.now().month);
    timeSlots = generateTimeSlots();
  }

  List<String> generateTimeSlots() {
    List<String> slots = [];
    TimeOfDay start = const TimeOfDay(hour: 10, minute: 0);
    TimeOfDay end = const TimeOfDay(hour: 21, minute: 0);

    while (start.hour < end.hour || (start.hour == end.hour && start.minute <= end.minute)) {
      final hour = start.hourOfPeriod == 0 ? 12 : start.hourOfPeriod;
      final period = start.period == DayPeriod.am ? "AM" : "PM";
      slots.add('${hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')} $period');
      start = TimeOfDay(hour: start.hour + 1, minute: 0);
    }
    return slots;
  }

  List<DateTime> getDatesForCurrentMonth() {
    final daysInMonth = DateTime(monthStartDate.year, monthStartDate.month + 1, 0).day;
    return List.generate(daysInMonth, (i) => DateTime(monthStartDate.year, monthStartDate.month, i + 1));
  }

  void goToPreviousMonth() {
    final prevMonth = DateTime(monthStartDate.year, monthStartDate.month - 1);
    if (!isSameOrBeforeCurrentMonth(prevMonth)) {
      setState(() {
        monthStartDate = prevMonth;
      });
    }
  }

  void goToNextMonth() {
    setState(() {
      monthStartDate = DateTime(monthStartDate.year, monthStartDate.month + 1);
    });
  }

  bool isSameOrBeforeCurrentMonth(DateTime date) {
    final now = DateTime.now();
    return (date.year < now.year) ||
        (date.year == now.year && date.month <= now.month);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final dates = getDatesForCurrentMonth();
    final monthLabel = DateFormat('MMMM yyyy').format(monthStartDate);

    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Set your time", style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold)),
             const SizedBox(height: 20),

        Row(
          children: [
            GestureDetector(
              onTap: goToPreviousMonth,
              child: const Icon(Icons.chevron_left, size: 30),
            ),
            Expanded(
              child: Center(
                child: Text(monthLabel, style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, fontSize: 16)),
              ),
            ),
            GestureDetector(
              onTap: goToNextMonth,
              child: const Icon(Icons.chevron_right, size: 30),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 80,
          child: ListView.builder(
            padding: const EdgeInsets.all(0),
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            itemBuilder: (context, index) {
              final date = dates[index];
              final isPast = date.isBefore(DateTime(today.year, today.month, today.day));
              final isSelected = selectedDate.day == date.day &&
                  selectedDate.month == date.month &&
                  selectedDate.year == date.year;
    
              return GestureDetector(
                onTap: isPast
                    ? null
                    : () {
                        setState(() {
                          selectedDate = date;
                        });
                      },
                child: Opacity(
                  opacity: isPast ? 0.3 : 1.0,
                  child: Container(
                    width: 14.w,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    // padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat.E().format(date).toUpperCase(),
                          style: GoogleFonts.plusJakartaSans(
                            color: isSelected ? Colors.white : const Color(0xff8C8C8C),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          date.day.toString(),
                          style: GoogleFonts.plusJakartaSans(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 30),
        Text("Time", style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: timeSlots.length,
            itemBuilder: (context, index) {
              final time = timeSlots[index];
              final isSelected = selectedTime == time;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTime = time;
                    print("Selected Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}");
                    print("Selected Time: $selectedTime");
                  });
                },
                child: Container(
                    width: 14.w,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    // padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          time.split(" ")[0],
                          style: GoogleFonts.plusJakartaSans(
                            color: isSelected ? Colors.white : const Color(0xff8C8C8C),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          time.split(" ")[1],
                          style: GoogleFonts.plusJakartaSans(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              );
            },
          ),
        ),
      ],
    
    );
  }
}
