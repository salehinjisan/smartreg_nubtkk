import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: RegistrationPage()));
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  _RegistrationPageState createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController advisorController = TextEditingController();

  String? selectedProgram;
  String? selectedSemester;

  List<Map<String, String>> selectedCourses = [];
  int totalCredits = 0;


  final List<String> programs = ["CSE", "ECSE"];

  final Map<String, List<Map<String, String>>> semesterCourses = {
    "1": [
      {"code": "CSE 1101", "title": "Introduction to Computers", "credit": "2"},
      {"code": "CSE 1103", "title": "Structured Programming Language", "credit": "3"},
      {"code": "CSE 1104", "title": "Structured Programming Language Lab", "credit": "1"},
      {"code": "MATH 1101", "title": "Mathematics I", "credit": "3"},
      {"code": "PHY 1101", "title": "Physics I", "credit": "3"},
      {"code": "CHEM 1101", "title": "Chemistry", "credit": "3"},
      {"code": "CHEM 1102", "title": "Chemistry Lab", "credit": "1"},
      {"code": "ENG 1105", "title": "English Language I", "credit": "3"},
      {"code": "GED 1101", "title": "Government and Sociology", "credit": "2"},
    ],
    "2": [
      {"code": "CSE 1201", "title": "Object-Oriented Programming I", "credit": "3"},
      {"code": "CSE 1202", "title": "Object-Oriented Programming I Lab", "credit": "1"},
      {"code": "CSE 1205", "title": "Digital Logic Design", "credit": "3"},
      {"code": "CSE 1206", "title": "Digital Logic Design Lab", "credit": "1"},
      {"code": "MATH 1203", "title": "Mathematics II", "credit": "3"},
      {"code": "PHY 1201", "title": "Physics II", "credit": "3"},
      {"code": "PHY 1202", "title": "Physics II Lab", "credit": "1"},
      {"code": "ENG 1205", "title": "English Language II", "credit": "3"},
      {"code": "GED 1201", "title": "Media and IT Law", "credit": "2"},
    ],
    "3": [
      {"code": "CSE 2101", "title": "Data Structure", "credit": "3"},
      {"code": "CSE 2102", "title": "Data Structure Lab", "credit": "1"},
      {"code": "CSE 2105", "title": "Discrete Mathematics", "credit": "3"},
      {"code": "CSE 2109", "title": "Object-Oriented Programming II", "credit": "3"},
      {"code": "CSE 2110", "title": "Object-Oriented Programming II Lab", "credit": "1"},
      {"code": "EEE 2101", "title": "Electrical Engineering & Circuit Analysis", "credit": "3"},
      {"code": "EEE 2102", "title": "Electrical Engineering & Circuit Analysis Lab", "credit": "1"},
      {"code": "MATH 2103", "title": "Mathematics III", "credit": "3"},
    ],
    "4": [
      {"code": "CSE 2211", "title": "Algorithms Design and Analysis", "credit": "3"},
      {"code": "CSE 2212", "title": "Algorithms Design and Analysis Lab", "credit": "1"},
      {"code": "CSE 2213", "title": "Numerical Methods", "credit": "2"},
      {"code": "CSE 2214", "title": "Numerical Methods Lab", "credit": "1"},
      {"code": "CSE 2216", "title": "Software Development I", "credit": "1"},
      {"code": "CSE 2217", "title": "Computer Architecture", "credit": "3"},
      {"code": "CSE 2209", "title": "Information System and Design", "credit": "2"},
      {"code": "MATH 2201", "title": "Mathematics IV", "credit": "3"},
      {"code": "IPE 2201", "title": "Industrial Management", "credit": "2"},
      {"code": "GED 2205", "title": "Economics", "credit": "2"},
    ],
    "5": [
      {"code": "CSE 3103", "title": "Database Management System", "credit": "3"},
      {"code": "CSE 3104", "title": "Database Management System Lab", "credit": "1"},
      {"code": "CSE 3107", "title": "Operating System", "credit": "3"},
      {"code": "CSE 3108", "title": "Operating System Lab", "credit": "1"},
      {"code": "CSE 3109", "title": "Software Engineering", "credit": "3"},
      {"code": "CSE 3111", "title": "Microprocessor and Microcontroller", "credit": "3"},
      {"code": "CSE 3112", "title": "Assembly Language Lab", "credit": "1"},
      {"code": "CSE 3113", "title": "Data Communication", "credit": "3"},
      {"code": "MATH 3103", "title": "Mathematics V", "credit": "2"},
      {"code": "MATH 3104", "title": "Probability & Statistics Lab", "credit": "1"},
    ],
    "6": [
      {"code": "CSE 3201", "title": "Software Development II", "credit": "1"},
      {"code": "IPE 3201", "title": "Industrial Management", "credit": "2"},
      {"code": "CSE 3203", "title": "Microprocessor & Assembly Language Programming", "credit": "3"},
      {"code": "CSE 3204", "title": "Microprocessor & Assembly Language Programming Lab", "credit": "1"},
      {"code": "CSE 3205", "title": "Theory of Computation", "credit": "3"},
      {"code": "CSE 3207", "title": "Mathematical Analysis for Computer Science", "credit": "3"},
      {"code": "CSE 3209", "title": "Information System and Design", "credit": "3"},
      {"code": "GED 3101", "title": "Financial & Managerial Accounting", "credit": "2"},
    ],
    "7": [
      {"code": "CSE 4100", "title": "Field Work / Industrial Training", "credit": "1"},
      {"code": "CSE 4101", "title": "Compiler Design", "credit": "3"},
      {"code": "CSE 4102", "title": "Compiler Design Lab", "credit": "1"},
      {"code": "CSE 4103", "title": "Artificial Intelligence", "credit": "3"},
      {"code": "CSE 4104", "title": "Artificial Intelligence Lab", "credit": "1"},
      {"code": "CSE 4105", "title": "Computer Networks", "credit": "3"},
      {"code": "CSE 4106", "title": "Computer Networks Lab", "credit": "1"},
      {"code": "CSE 4107", "title": "Cyber Security", "credit": "3"},
      {"code": "CSE 4108", "title": "Cyber Security Lab", "credit": "1"},
      {"code": "GED 4101", "title": "Research Methodology", "credit": "2"},
    ],
    "8": [
      {"code": "CSE 4200", "title": "Project & Thesis", "credit": "4"},
      {"code": "CSE 4201", "title": "Embedded System", "credit": "3"},
      {"code": "CSE 4202", "title": "Embedded System Lab", "credit": "1"},
      {"code": "CSE 4203", "title": "Mobile Computing", "credit": "3"},
      {"code": "CSE 4204", "title": "Mobile Computing Lab", "credit": "1"},
      {"code": "CSE 4205", "title": "Neural Network", "credit": "3"},
      {"code": "CSE 4206", "title": "Neural Network Lab", "credit": "1"},
      {"code": "CSE 4207", "title": "Pattern Recognition", "credit": "3"},
      {"code": "CSE 4208", "title": "Pattern Recognition Lab", "credit": "1"},
    ],
  };

  void updateCourses() {
    if (selectedSemester != null) {
      selectedCourses = List.from(semesterCourses[selectedSemester!]!);
      updateTotalCredits();
      setState(() {});
    }
  }

  void updateTotalCredits() {
    totalCredits = selectedCourses.fold(
      0,
      (sum, course) => sum + int.parse(course["credit"]!),
    );
    setState(() {});
  }

  void removeCourse(int index) {
    setState(() {
      selectedCourses.removeAt(index);
      updateTotalCredits();
    });
  }

  // Updated: show semester dropdown then list of courses with checkboxes for multi-select
  void addMoreSemesterCourses() {
    showDialog(
      context: context,
      builder: (context) {
        String? addSem;
        // track selected codes in dialog
        final Set<String> selectedCourseCodes = {};

        return StatefulBuilder(
          builder: (context, setStateDialog) {
            final List<Map<String, String>> coursesForDropdown =
                addSem != null ? semesterCourses[addSem!]! : [];

            return AlertDialog(
              title: const Text("Add Courses From Semester"),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: "Select Semester",
                        border: OutlineInputBorder(),
                      ),
                      items: semesterCourses.keys
                          .map((sem) => DropdownMenuItem(value: sem, child: Text("$sem")))
                          .toList(),
                      onChanged: (value) {
                        setStateDialog(() {
                          addSem = value;
                          selectedCourseCodes.clear();
                        });
                      },
                      value: addSem,
                    ),
                    const SizedBox(height: 12),
                    addSem == null
                        ? const SizedBox()
                        : Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: coursesForDropdown.length,
                              itemBuilder: (context, index) {
                                final course = coursesForDropdown[index];
                                final code = course["code"]!;
                                final title = course["title"]!;
                                final credit = course["credit"]!;
                                final alreadySelected =
                                    selectedCourses.any((c) => c["code"] == code);

                                return CheckboxListTile(
                                  value: selectedCourseCodes.contains(code) || alreadySelected,
                                  onChanged: (checked) {
                                    setStateDialog(() {
                                      if (checked == true) {
                                        selectedCourseCodes.add(code);
                                      } else {
                                        selectedCourseCodes.remove(code);
                                      }
                                    });
                                  },
                                  title: Text("$code - $title"),
                                  subtitle: Text("Credit: $credit"),
                                  controlAffinity: ListTileControlAffinity.leading,
                                  // disable checkbox if already in selectedCourses (but allow uncheck to remove from selection)
                                  secondary: alreadySelected
                                      ? const Icon(Icons.check_circle, color: Colors.green)
                                      : null,
                                );
                              },
                            ),
                          ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    // Add selected courses to main list, avoid duplicates
                    if (addSem != null && selectedCourseCodes.isNotEmpty) {
                      final coursesToAdd = semesterCourses[addSem!]!
                          .where((course) => selectedCourseCodes.contains(course["code"]))
                          .toList();
                      setState(() {
                        for (var c in coursesToAdd) {
                          if (!selectedCourses.any((sc) => sc["code"] == c["code"])) {
                            selectedCourses.add(c);
                          }
                        }
                        updateTotalCredits();
                      });
                    }
                    Navigator.pop(context);
                  },
                  child: const Text("Add Selected Courses"),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF008080), // Teal background
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 28),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Center(
  child: Image.asset(
    'assets/nubtk_logo.jpg', 
    height: 120,
    width: 120,
  ),
),

                const Text(
                  "NORTHERN UNIVERSITY OF BUSINESS AND TECHNOLOGY, KHULNA",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 20),
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "REGISTRATION FORM",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Row: ID and Program (Department)
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: idController,
                                decoration: const InputDecoration(
                                  labelText: "Student ID",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                decoration: const InputDecoration(
                                  labelText: "Department",
                                  border: OutlineInputBorder(),
                                ),
                                items: programs
                                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    selectedProgram = value;
                                  });
                                },
                                value: selectedProgram,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row: Semester and Advisor
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                decoration: const InputDecoration(
                                  labelText: "Semester",
                                  border: OutlineInputBorder(),
                                ),
                                items: semesterCourses.keys
                                    .map((sem) => DropdownMenuItem(value: sem, child: Text("$sem")))
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    selectedSemester = value;
                                    updateCourses();
                                  });
                                },
                                value: selectedSemester,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: advisorController,
                                decoration: const InputDecoration(
                                  labelText: "Advisor",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // Courses table (if any)
                        selectedCourses.isNotEmpty
                            ? Column(
                                children: [
                                  Table(
                                    border: TableBorder.all(),
                                    columnWidths: const {
                                      0: FixedColumnWidth(40),
                                      1: FixedColumnWidth(110),
                                      2: FlexColumnWidth(),
                                      3: FixedColumnWidth(60),
                                      4: FixedColumnWidth(40),
                                    },
                                    children: [
                                      TableRow(
                                        decoration: BoxDecoration(color: Colors.grey.shade200),
                                        children: const [
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text("SL", style: TextStyle(fontWeight: FontWeight.bold)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text("Course Code", style: TextStyle(fontWeight: FontWeight.bold)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text("Title", style: TextStyle(fontWeight: FontWeight.bold)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text("Credit", style: TextStyle(fontWeight: FontWeight.bold)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text("Del", style: TextStyle(fontWeight: FontWeight.bold)),
                                          ),
                                        ],
                                      ),
                                      for (int i = 0; i < selectedCourses.length; i++)
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Text("${i + 1}"),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Text(selectedCourses[i]["code"]!),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Text(selectedCourses[i]["title"]!),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Text(selectedCourses[i]["credit"]!),
                                            ),
                                            IconButton(
  icon: const Icon(
    Icons.delete,
    color: Colors.redAccent, 
    size: 22,
  ),
  onPressed: () {
    removeCourse(i);
  },
),

                                          ],
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Total Credits: $totalCredits"),
                                      ElevatedButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              title: const Text("Registration Successful"),
                                              content: Text(
                                                "ID: ${idController.text}\n"
                                                "Program: $selectedProgram\n"
                                                "Semester: $selectedSemester\n"
                                                "Advisor: ${advisorController.text}\n"
                                                "Total Credits: $totalCredits",
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.pop(context),
                                                  child: const Text("OK"),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        child: const Text("Register"),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              )
                            : const SizedBox(),

                        // Add Courses button
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.add),
                            label: const Text("Add Courses"),
                            onPressed: addMoreSemesterCourses,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

