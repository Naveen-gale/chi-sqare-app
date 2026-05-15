import 'package:flutter/material.dart';
import 'chi_square_logic.dart'; // Ensure this contains calculateChiSquare and getResult

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController observedController = TextEditingController();
  final TextEditingController expectedController = TextEditingController();

  double? chiResult;
  String resultText = "";
  String? errorMessage;

  void calculate() {
    // Clear previous errors and hide keyboard
    FocusScope.of(context).unfocus();
    setState(() {
      errorMessage = null; 
    });

    try {
      if (observedController.text.isEmpty || expectedController.text.isEmpty) {
        throw FormatException("Please enter both observed and expected values.");
      }

      List<double> observed = observedController.text
          .split(',')
          .map((e) => double.parse(e.trim()))
          .toList();

      List<double> expected = expectedController.text
          .split(',')
          .map((e) => double.parse(e.trim()))
          .toList();

      if (observed.length != expected.length) {
        throw FormatException("Lists must have the same number of items.");
      }

      double chi = calculateChiSquare(observed, expected);
      double tableValue = 11.0; // df = 5 (default example)
      String result = getResult(chi, tableValue);

      setState(() {
        chiResult = chi;
        resultText = result;
      });
    } catch (e) {
      setState(() {
        chiResult = null;
        resultText = "";
        errorMessage = e is FormatException 
            ? e.message 
            : "Invalid input. Please use numbers separated by commas.";
      });
    }
  }

  void clearInputs() {
    observedController.clear();
    expectedController.clear();
    setState(() {
      chiResult = null;
      resultText = "";
      errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi-Square Analyzer" ,
        style: TextStyle
        (color: Colors.black
         ,fontFamily: 'Poppins'
         ,fontSize: 30,fontWeight: FontWeight.bold
         ,letterSpacing: 2
         ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Section
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: observedController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Observed Values",
                        hintText: "e.g. 8, 12, 9, 11, 10, 10",
                        prefixIcon: const Icon(Icons.visibility),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: expectedController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Expected Values",
                        hintText: "e.g. 10, 10, 10, 10, 10, 10",
                        prefixIcon: const Icon(Icons.fact_check),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Error Message Display
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),

            const SizedBox(height: 12),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: clearInputs,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Clear"),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: calculate,
                  icon: const Icon(Icons.calculate),
                  label: const Text("Calculate"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),

            // Results Section (Only displays if calculation is successful)
            if (chiResult != null)
              Card(
                color: Colors.blue.shade50,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        "Analysis Result",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 10),
                      Text(
                        "Chi-Square Value: ${chiResult!.toStringAsFixed(4)}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Conclusion: $resultText",
                        style: TextStyle(
                          fontSize: 16, 
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}