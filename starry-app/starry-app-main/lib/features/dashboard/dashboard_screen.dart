import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<String> courseName = ['English', 'Science', 'Mathematics'];

  String? selectedValue;
  // final _formKey = GlobalKey<FormState>();
  late List<ChartData> data;

  @override
  void initState() { 
    data = [  
      ChartData('Mon', 2),
      ChartData('Tue', 6),  
      ChartData('Wed', 1),
      ChartData('Thu', 0),
      ChartData('Fri', 3),
      ChartData('Sat', 7),
      ChartData('Sun', 4),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),
      appBar: AppBar(title: const Text('Dashboard')),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            dashboardHeader(context),
            const SizedBox(width: 0.0, height: 22),
            buildCharts(),
            Padding(
              padding: Dimension.of(context).edgeInsetsHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: activityDetailsCard(
                          countDetails: '6',
                          label: 'Upcoming Classes',
                          icon: Icons.upcoming_rounded,
                          iconColorBg: null,
                        ),
                      ),
                      const SizedBox(width: 10, height: 0.0),
                      Expanded(
                        child: activityDetailsCard(
                          countDetails: '2',
                          label: 'Course In Progress',
                          icon: Icons.book_rounded,
                          iconColorBg: null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 0.0, height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: activityDetailsCard(
                          countDetails: '3',
                          label: 'Completed Course',
                          icon: Icons.check_circle_rounded,
                          iconColorBg: null,
                        ),
                      ),
                      const SizedBox(width: 10, height: 0.0),
                      Expanded(
                        child: activityDetailsCard(
                          countDetails: '0',
                          label: 'Ongoing Class',
                          icon: Icons.library_books_rounded,
                          iconColorBg: null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 0.0, height: 100)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  SfCartesianChart buildCharts() {
    return SfCartesianChart(
      primaryXAxis: const CategoryAxis(),
      primaryYAxis: const NumericAxis(minimum: 0, maximum: 8, interval: 1),

      // Enable horizontal scrolling
      zoomPanBehavior: ZoomPanBehavior(
        enablePanning: true,
        zoomMode: ZoomMode.x,
      ),

      tooltipBehavior: TooltipBehavior(enable: true),

      series: <CartesianSeries<ChartData, String>>[
        ColumnSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData data, index) => data.x, // e.g. "Mon", "Tue"
          yValueMapper: (ChartData data, index) => data.y, // study minutes
          dataLabelSettings: const DataLabelSettings(
            isVisible: true,
            textStyle: TextStyle(fontSize: 10),
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
      ],
    );
  }

  Container activityDetailsCard({
    required String label,
    required String countDetails,
    required IconData icon,
    required Color? iconColorBg,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColorBg ?? const Color.fromARGB(188, 187, 222, 251),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16),
          ),
          const SizedBox(width: 0.0, height: 16),
          LabelTextUtil(text: label, textColor: Colors.grey),
          const SizedBox(width: 0.0, height: 8),
          HeadingTextUtil(text: countDetails, fontWeight: FontWeight.w700),
        ],
      ),
    );
  }

  Padding dashboardHeader(BuildContext context) {
    return Padding(
      padding: Dimension.of(context).edgeInsetsHorizontal,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Color.fromARGB(255, 16, 88, 146), Colors.lightBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,   
          ),
        ),
        child: Row( 
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,  
                children: [
                  const HeadingTextUtil(
                    text: 'Hello, Student!',

                    size: HeadingSize.medium,
                    isOnInverseSurface: true,
                    fontWeight: FontWeight.bold,
                  ),
                  const BodyTextUtil(
                    text: 'Track growth, celebrate your milestones.',
                    size: BodySize.medium,
                    isOnInverseSurface: true,
                  ),
                  const SizedBox(width: 0.0, height: 20),
                  dropDown(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  DropdownButtonFormField2<String> dropDown() {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.zero, // button padding handles sizing
        border: InputBorder.none,
      ),
      hint: const Text('All Courses'),
      items: courseName
          .map(
            (item) => DropdownMenuItem<String>(value: item, child: Text(item)),
          )
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedValue = value;
        });
      },
      value: selectedValue,

      // ------------------------------
      // Use a custom button
      // ------------------------------
      customButton: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            const BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LabelTextUtil(text: selectedValue ?? 'All Courses'),

            const Icon(Icons.arrow_drop_down, color: Colors.black45, size: 24),
          ],
        ),
      ),

      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 32),
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y);

  final String x;
  final double y;
}
