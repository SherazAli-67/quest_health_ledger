import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

class EndFast extends StatelessWidget{
  const EndFast({super.key});
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * 0.87, // Restrict height to 60%
      child: Scaffold(

        body: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppIcons.icSnake),
            Container(
              height:size.height * 0.87,
              color: Colors.black.withOpacity(0.83),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Are you sure you want to end your fast", style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500), textAlign: TextAlign.center,),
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
                          Navigator.pop(context, true);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red[800],
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
                        ), child: const Text("END FAST",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600, color: Colors.white),),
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
        )
      ),
    );
  }

}