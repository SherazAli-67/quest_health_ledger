import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

import '../../../res/app_text_styles.dart';

class RemoveLedger extends StatelessWidget{
  const RemoveLedger({super.key, required this.fast});
  final FastModel fast;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          alignment: Alignment.center,
          children: [

            Image.asset(AppIcons.icSnake),
            Container(
              height: double.infinity,
              color: Colors.black.withOpacity(0.83),
            ),
            const Positioned(
              top: 60,
              right: 20,
              left: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("QUEST*", style: AppTextStyles.headingTextStyle),
                  Text("FASTING LEDGER", style: TextStyle(fontSize: 24, color: Colors.white),)
                ],
              ),),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Are you sure you want to delete this entry", style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500), textAlign: TextAlign.center,),
                  const SizedBox(height: 30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: (){
                          Navigator.pop(context, false);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
                        ), child: const Text("CANCEL",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500, color: Colors.black),),
                      ),
                      ElevatedButton(
                        onPressed: (){
                          context.read<FastingProvider>().removeFastFromLedgers(fast);
                          Navigator.pop(context, true);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red[800],
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
                        ), child: const Text("DELETE",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600, color: Colors.white),),
                      )
                    ],
                  ),
                ],
              ),
            ),
            const Positioned(
                bottom:40,
                child: Text("ACME X LLCS", style:TextStyle( fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),))
          ],
        ),
    );
  }

}