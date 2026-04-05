import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_converter/core/app_strings.dart';
import 'package:unit_converter/presentation/provider/converter_provider.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ConverterProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 10,
                offset: Offset(0, 5),
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                AppStrings.resultLabel,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
              Divider(color: Colors.blueAccent,),
              Text(
                provider.result,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: Colors.blueAccent),
              ),
            ],
          ),
        );
      },
    );
  }
}