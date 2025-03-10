import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/export/export_data.dart';
import '../../../providers/theme_service_provider.dart';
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
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return Column(
      children: [
        Column(
          children: List.generate(exportType.length, (index){
            return SizedBox(
              height: 40,
              child: RadioListTile(
                splashRadius: 0,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                fillColor: WidgetStateProperty.all(textIconColor),
                value: exportType[index],  // Unique value for pounds
                groupValue: selectedExportType,  // Use provider's state
                onChanged: (val) {
                  setState(()=> selectedExportType = val!);
                },
                title: Text(
                  exportType[index],
                  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 10,),
        TextButton(onPressed: (){}, child: TextButton(
          onPressed: (){
            if(selectedExportType == 'PDF'){
              ExportData.exportToPDF(context: context);
            }else if(selectedExportType == 'CSV'){
              ExportData.exportToCSV(context: context);
            }else if(selectedExportType == 'TXT'){
              ExportData.exportToTXT(context: context);
            }else if(selectedExportType == 'XML'){
              ExportData.exportToXML(context: context);
            }
          },
          child: Row(
            children: [
              Text("Export All Data", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
              const SizedBox(width: 10,),
              Icon(Icons.arrow_forward, color: textIconColor,)
            ],
          ),
        ))
      ],
    );
  }
}