import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_strings.dart';
import '../provider/converter_provider.dart';
import '../widgets/category_selector.dart';
import '../widgets/input_fields.dart';
import '../widgets/result_card.dart';
import '../widgets/unit_dropdown.dart';

class ConverterScreen extends StatelessWidget {
  const ConverterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();
    return Scaffold(
      appBar: AppBar(
          title: Text(AppStrings.appTitle, style: TextStyle(color: Colors.white, fontSize: 24),),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategorySelector(),
              const SizedBox(height: 10,),
              Text(
                AppStrings.enterValue,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              InputField(),
              Text(
                AppStrings.fromLabel,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              UnitDropdown(
                selectedUnit: provider.fromUnit,
                units: provider.currentUnits,
                onChanged: (value) {
                  context.read<ConverterProvider>().updateFromUnit(
                    value!,
                  );
                },
              ),
              Center(
                child: IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: () => context.read<ConverterProvider>().swap(),
                  icon: Icon(Icons.swap_vert, color: Colors.white, size: 36,),
                ),
              ),
              UnitDropdown(
                selectedUnit: provider.toUnit,
                units: provider.currentUnits,
                onChanged: (value) {
                  context.read<ConverterProvider>().updateToUnit(value!);
                },
              ),
              const SizedBox(height: 10,),
              ResultCard(),
            ],
          ),
        ),
      ),
    );
  }
}