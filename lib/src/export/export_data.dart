import 'dart:io';
import 'package:csv/csv.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';

import '../models/fast_model.dart';
import '../models/foods_model.dart';
import '../models/weight_model.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:xml/xml.dart' as xml;

class ExportData {
  static Future<void> exportToCSV({required BuildContext context}) async {

    List<FastModel> fasting = Provider.of<FastingProvider>(context, listen: false).fastingLedgerList;
    List<FoodsModel> foods = Provider.of<FoodsProvider>(context, listen: false).foodsConsumed;
    List<WeightModel> weights = Provider.of<WeightProvider>(context, listen: false).weightConsumed;

    DateFormat dateFormat = DateFormat('MMMM d, yyyy');
    List<List<dynamic>> fastingRows = [
      ["Fast ID", "Start Date", "End Date", "Status"]
    ];
    fastingRows.addAll(fasting.map((e) => [e.fastID, dateFormat.format(e.startDateTime), dateFormat.format(e.endDateTime), e.status]));

    List<List<dynamic>> foodsRows = [
      ["Food ID", "Food Name", "Calories", "Created At"]
    ];
    foodsRows.addAll(foods.map((e) => [e.foodID, e.foodName, e.caloriesCount, dateFormat.format(e.createdAt)]));

    List<List<dynamic>> weightsRows = [
      ["Weight ID", "Weight", "Date"]
    ];
    weightsRows.addAll(weights.map((e) => [e.weightID, e.weight, dateFormat.format(e.dateTime)]));

    String csvData = const ListToCsvConverter().convert([...fastingRows, [], ...foodsRows, [], ...weightsRows]);

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Quest Health Ledger.csv');
    await file.writeAsString(csvData);

    _showExportSnackBar(context, file.path);
  }

  static Future<void> exportToPDF({required BuildContext context}) async {

    List<FastModel> fasting = Provider.of<FastingProvider>(context, listen: false).fastingLedgerList;
    List<FoodsModel> foods = Provider.of<FoodsProvider>(context, listen: false).foodsConsumed;
    List<WeightModel> weights = Provider.of<WeightProvider>(context, listen: false).weightConsumed;

    final pdf = pw.Document();

    final dateFormat = DateFormat('MMMM d, yyyy');
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("Fasting Data", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.TableHelper.fromTextArray(
              context: context,
              data: [
                ["Fast ID", "Start Date", "End Date", "Status"],
                ...fasting.map((e) => [e.fastID, dateFormat.format(e.startDateTime),dateFormat.format(e.endDateTime), e.status])
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Text("Foods Data", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.TableHelper.fromTextArray(
              context: context,
              data: [
                ["Food ID", "Food Name", "Calories", "Created At"],
                ...foods.map((e) => [e.foodID, e.foodName, e.caloriesCount, dateFormat.format(e.createdAt)])
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Text("Weights Data", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.TableHelper.fromTextArray(
              context: context,
              data: [
                ["Weight ID", "Weight", "Date"],
                ...weights.map((e) => [e.weightID, e.weight, dateFormat.format(e.dateTime)])
              ],
            ),
          ],
        ),
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/Quest Health Ledger.pdf");
    await file.writeAsBytes(await pdf.save());

    _showExportSnackBar(context, file.path);
  }

  static Future<void> exportToTXT({required BuildContext context}) async {

    List<FastModel> fasting = Provider.of<FastingProvider>(context, listen: false).fastingLedgerList;
    List<FoodsModel> foods = Provider.of<FoodsProvider>(context, listen: false).foodsConsumed;
    List<WeightModel> weights = Provider.of<WeightProvider>(context, listen: false).weightConsumed;

    final dateFormat = DateFormat('MMMM d, yyyy');
    StringBuffer buffer = StringBuffer();

    buffer.writeln("QUEST Health Ledger\n");
    for (var fast in fasting) {
      buffer.writeln("ID: ${fast.fastID}, Start: ${dateFormat.format(fast.startDateTime)}, End: ${dateFormat.format(fast.endDateTime)}, Status: ${fast.status}");
    }

    buffer.writeln("\nFoods Data:");
    for (var food in foods) {
      buffer.writeln("ID: ${food.foodID}, Name: ${food.foodName}, Calories: ${food.caloriesCount}, Created At: ${dateFormat.format(food.createdAt)}");
    }

    buffer.writeln("\nWeights Data:");
    for (var weight in weights) {
      buffer.writeln("ID: ${weight.weightID}, Weight: ${weight.weight}, Date: ${dateFormat.format(weight.dateTime)}");
    }

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Quest Health Ledger.txt');
    await file.writeAsString(buffer.toString());

    _showExportSnackBar(context, file.path);
  }

  static Future<void> exportToXML({required BuildContext context}) async {

    List<FastModel> fasting = Provider.of<FastingProvider>(context, listen: false).fastingLedgerList;
    List<FoodsModel> foods = Provider.of<FoodsProvider>(context, listen: false).foodsConsumed;
    List<WeightModel> weights = Provider.of<WeightProvider>(context, listen: false).weightConsumed;

    DateFormat dateFormat = DateFormat('MMMM d, yyyy');
    final builder = xml.XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8"');
    builder.element('DataExport', nest: () {
      builder.element('Fasting', nest: () {
        for (var fast in fasting) {
          builder.element('Fast', nest: () {
            builder.element('FastID', nest: fast.fastID);
            builder.element('StartDate', nest: dateFormat.format(fast.startDateTime));
            builder.element('EndDate', nest: dateFormat.format(fast.endDateTime));
            builder.element('Status', nest: fast.status);
          });
        }
      });

      builder.element('Foods', nest: () {
        for (var food in foods) {
          builder.element('Food', nest: () {
            builder.element('FoodID', nest: food.foodID.toString());
            builder.element('FoodName', nest: food.foodName);
            builder.element('Calories', nest: food.caloriesCount.toString());
            builder.element('CreatedAt', nest: dateFormat.format(food.createdAt));
          });
        }
      });

      builder.element('Weights', nest: () {
        for (var weight in weights) {
          builder.element('Weight', nest: () {
            builder.element('WeightID', nest: weight.weightID);
            builder.element('Weight', nest: weight.weight.toString());
            builder.element('DateTime', nest: dateFormat.format(weight.dateTime));
          });
        }
      });
    });

    final xmlDocument = builder.buildDocument();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Quest Health Ledger.xml');
    await file.writeAsString(xmlDocument.toXmlString(pretty: true));

    _showExportSnackBar(context, file.path);
  }


  static void _showExportSnackBar(BuildContext context, String filePath) {
    final snackBar = SnackBar(
      content: Text("File exported successfully: $filePath"),
      action: SnackBarAction(
        label: "Open",
        onPressed: ()=> OpenFilex.open(filePath),
      ),
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}