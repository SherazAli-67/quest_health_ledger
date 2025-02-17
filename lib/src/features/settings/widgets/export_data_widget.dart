import 'package:flutter/material.dart';
import '../../../res/app_strings.dart';

class ExportDataWidget extends StatefulWidget{
  const ExportDataWidget({super.key});

  @override
  State<ExportDataWidget> createState() => _ExportDataWidgetState();
}

class _ExportDataWidgetState extends State<ExportDataWidget> {
  String selectedExportType = '';

  List<String> exportType = [
    'PDF',
    'CSV',
    'TXT',
    'XML'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: List.generate(exportType.length, (index){
            return SizedBox(
              height: 40,
              child: RadioListTile(
                splashRadius: 0,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                fillColor: WidgetStateProperty.all(Colors.white),
                value: exportType[index],  // Unique value for pounds
                groupValue: selectedExportType,  // Use provider's state
                onChanged: (val) {
                  setState(()=> selectedExportType = val!);
                },
                title: Text(
                  exportType[index],
                  style: const TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: Colors.white),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 10,),
        TextButton(onPressed: (){}, child: const Row(
          children: [
            Text("Export All Data", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: Colors.white),),
            SizedBox(width: 10,),
            Icon(Icons.arrow_forward, color: Colors.white,)
          ],
        ))
      ],
    );
  }
}