import 'package:flutter/material.dart';

import 'constants.dart';

class TimesNeeded extends StatelessWidget {
  final String division;
  final String stage;
  final String divAbb;
  final double bestStage;

  const TimesNeeded({
    super.key,
    required this.division,
    required this.stage,
    required this.divAbb,
    required this.bestStage,
  });

  @override
  Widget build(BuildContext context) {
    double bestAvgStr = stage == 'Outer Limits' ? bestStage / 3 : bestStage / 4;
    String bestStageClass;

    //Account for the different number of scored strings for Outer Limits.
    int numStrings;
    stage == 'Outer Limits' ? numStrings = 3 : numStrings = 4;

    //Calculate and show the minimum average string times needed for each class for this stage and division.
    double stagePeak = getStagePeak(stage, division);
    String gmTime = ((stagePeak / .95) / numStrings).toStringAsFixed(2);
    String mTime = ((stagePeak / .85) / numStrings).toStringAsFixed(2);
    String aTime = ((stagePeak / .75) / numStrings).toStringAsFixed(2);
    String bTime = ((stagePeak / .60) / numStrings).toStringAsFixed(2);
    String cTime = ((stagePeak / .40) / numStrings).toStringAsFixed(2);

    if (bestAvgStr <= (stagePeak / .95) / numStrings) {
      bestStageClass = 'GM';
    } else if (bestAvgStr <= (stagePeak / .85) / numStrings) {
      bestStageClass = 'M';
    } else if (bestAvgStr <= (stagePeak / .75) / numStrings) {
      bestStageClass = 'A';
    } else if (bestAvgStr <= (stagePeak / .60) / numStrings) {
      bestStageClass = 'B';
    } else if (bestAvgStr <= (stagePeak / .40) / numStrings) {
      bestStageClass = 'C';
    } else {
      bestStageClass = 'D';
    }

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "String Time Goals",
          ),
          toolbarHeight: 40,
          backgroundColor: Constants.mtGreen,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
              ),
              child: FittedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$divAbb:',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.greenAccent
                            : Constants.mtGreen,
                      ),
                    ),
                    Text(
                      ' $stage',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.greenAccent
                            : Constants.mtGreen,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      right: 20.0,
                    ),
                    child: Text(
                      'Your best average string time:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.greenAccent
                            : Constants.mtGreen,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20.0,
                      right: 4.0,
                    ),
                    child: Text(
                      bestStage == 0.0
                          ? '—No best stage time entered—'
                          : bestAvgStr.toStringAsFixed(2),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.greenAccent
                            : Constants.mtGreen,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 4,
                    ),
                    child: Text(
                      bestAvgStr == 0.0 ? '' : '($bestStageClass)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.greenAccent
                            : Constants.mtGreen,
                        fontSize: 24,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      right: 20.0,
                    ),
                    child: Text(
                      'Average string time needed for:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Constants.mtGreen,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            ClassTimes(
              classLetter: 'GM',
              time: gmTime,
              bestAvgStr: bestAvgStr,
            ),
            const SizedBox(
              height: 10,
            ),
            ClassTimes(
              classLetter: 'M',
              time: mTime,
              bestAvgStr: bestAvgStr,
            ),
            const SizedBox(
              height: 10,
            ),
            ClassTimes(
              classLetter: 'A',
              time: aTime,
              bestAvgStr: bestAvgStr,
            ),
            const SizedBox(
              height: 10,
            ),
            ClassTimes(
              classLetter: 'B',
              time: bTime,
              bestAvgStr: bestAvgStr,
            ),
            const SizedBox(
              height: 10,
            ),
            ClassTimes(
              classLetter: 'C',
              time: cTime,
              bestAvgStr: bestAvgStr,
            ),
            const SizedBox(
              height: 70,
            ),
            FittedBox(
              child: Row(children: [
                Padding(
                  padding: EdgeInsets.only(left: 30, right: 30),
                  child: Text(
                    'Note: Times shown are the minimum needed for the class\n and may not be precise due to rounding.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 60,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.greenAccent
                          : Constants.mtGreen,
                    ),
                  ),
                )
              ]),
            )
          ],
        ),
      ),
    );
  }

  static double getStagePeak(String stageName, String div) {
    switch (stageName) {
      case '5 to Go':
        return Constants.getPeak5(div);

      case 'Showdown':
        return Constants.getPeakShow(div);

      case 'Smoke & Hope':
        return Constants.getPeakSH(div);

      case 'Outer Limits':
        return Constants.getPeakOL(div);

      case 'Accelerator':
        return Constants.getPeakAcc(div);

      case 'Pendulum':
        return Constants.getPeakPend(div);

      case 'Speed Option':
        return Constants.getPeakSpeed(div);

      case 'Roundabout':
        return Constants.getPeakRound(div);
    }
    return 0;
  }
}

//Custom widget to reduce redundant code
class ClassTimes extends StatelessWidget {
  const ClassTimes({
    super.key,
    required this.classLetter,
    required this.time,
    required this.bestAvgStr,
  });

  final String classLetter;
  final String time;
  final double bestAvgStr;

  @override
  Widget build(BuildContext context) {
    double timeCut = (double.parse(time) - bestAvgStr);
    String cutNeeded = timeCut > 0 ? '' : '(${timeCut.toStringAsFixed(2)})';
    return FittedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$classLetter:  $time',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Constants.mtGreen,
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 16),
            child: Text(
              (cutNeeded),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Constants.mtGreen,
              ),
            ),
          )
        ],
      ),
    );
  }
}
