import 'package:flutter/material.dart';

import 'constants.dart';

class Help extends StatelessWidget {
  const Help({super.key});

  @override
  Widget build(BuildContext context) {
    String bullet = '\u2022';

    return Scaffold(
        appBar: AppBar(
          title: const Text('Using Match Tracker'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Column(
                children: <Widget>[
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 14.0,
                        // color: Colors.black,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Getting Started\r\n',
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.greenAccent
                                    : Constants.mtGreen,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                          ),
                        ),
                        TextSpan(
                          style: TextStyle(
                            fontSize: 18.0,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                          ),
                          text:
                              'Begin by using the drop-down menu on the home page to select the first division (gun type) '
                              'you wish to track. The scoring screen for that division will appear. '
                              'Using the SCSA website (www.scsa.org) or your own records, '
                              'enter your best times (the times used for classification) into the “Today” field for '
                              'each stage you’ve shot (decimals are added automatically). When you tap out of the field, '
                              'that time will show up as your “Best” time for that stage. When finished entering times '
                              'for all stages for which you have scores, tap the “Clear Today” button to delete the “Today” '
                              'times and make ready to shoot your next match.\r\n\n'
                              'If you mistakenly enter a best time that is lower than your actual time, select “Edit Best Time” '
                              'from the division overflow menu (three dots at the top right of the screen) to correct it. '
                              'If you accidentally entered a higher time for a stage, simply reenter the correct time in the “Today” '
                              'field and accept the change when you exit. If you’re new to Steel Challenge shooting and have '
                              'no classification record, just entering your times during your first match will establish best '
                              'times for each stage you shoot. \r\n\n',
                        ),
                        TextSpan(
                          text: 'Scoring a Match\r\n',
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.greenAccent
                                    : Constants.mtGreen,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                          ),
                        ),
                        TextSpan(
                          style: TextStyle(
                            fontSize: 18.0,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                          ),
                          text:
                              'As you select divisions to track, the home page will display each division you '
                              'have selected (up to four) in that session. Thus, as you change guns during a match, you may '
                              'select your other division(s) without using the drop-down list. Press and hold any '
                              'division you want to remove from your recents list. Use the overflow menu '
                              'to clear the list of recent guns or to save '
                              'the list so that your favorite divisions will appear each time you open the app.\r\n\n'
                              'To score a match and update your overall classification, just enter your '
                              'times for each stage as you shoot, being sure to tap outside the field to '
                              'complete the entry. If you’re shooting more than one gun '
                              'in a match, tap the “Change Guns” button or a back (arrow) button to return to the '
                              'home page and select another division. If you enter a '
                              'time for a stage that is lower than your previous best time, you will be '
                              'asked to confirm that you want to set a new best time for that stage. As '
                              'the match progresses, you can track your total time and class rating for '
                              'the match. Any new best times you set will be calculated into your best '
                              'overall scores so you can immediately see how your classification will be '
                              'affected. Total time cuts from your previous best times for that division will also be shown '
                              'at the center bottom of the screen.\r\n\n',
                        ),
                        TextSpan(
                          text: 'Cool Features\r\n',
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.greenAccent
                                    : Constants.mtGreen,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                          ),
                        ),
                        TextSpan(
                            style: TextStyle(
                              fontSize: 18.0,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            text:
                                '$bullet Tap any stage name to bring up a stage diagram for that stage and hear '
                                'what the stage sounds like being shot by a professional or top GM shooter (if app sounds have not been turned off).\r\n\n$bullet Tap and hold any '
                                '“Best” time to see (in a popup) the average string times it took to '
                                'achieve that stage score. Tap “More” in the popup to see the average '
                                'string times needed for each class for that division and stage. \r\n\n$bullet Select “Track Class” from any division menu to '
                                'see how many seconds you must cut from your overall time to achieve '
                                'higher classifications in that division. (The time cuts shown will be '
                                'most valid after you have shot all eight SCSA classification stages.) \r\n\n'
                                '$bullet Select “Override Class” from the division menu if your current percentage does '
                                'not support your official classification in that division. You may also remove any previous overrides.\r\n\n$bullet Select '
                                '“Track Best Strings” from the division menu to record your best strings for '
                                'each stage. \r\n\n$bullet Select “Show String Time Goals” from any division menu to see the minimum average string times needed for each class in a stage.  \r\n\n$bullet Select "Show/Hide Today Times” to toggle display of current match '
                                'times on or off. \r\n\n$bullet From the home screen menu, select “Classification Summary” '
                                'to see your current percentage and class for every division for '
                                'which you have a classification. \r\n\n$bullet From the home screen menu, select “App Sounds On/Off” to enable or disable app sounds. \r\n\n$bullet Select '
                                '“Resources” from the main menu to see a list of useful links for Steel Challenge competitors.\r\n\n$bullet New with Version 2.3.1: '
                                ' From the home screen menu, select "App Dark Mode On/Off" to switch the screen display between light and dark modes independent of the overall platform setting.\r\n\n'),
                        TextSpan(
                          text: 'Contact Us\r\n',
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.greenAccent
                                    : Constants.mtGreen,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                          ),
                        ),
                        TextSpan(
                          style: TextStyle(
                            fontSize: 18.0,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                          ),
                          text:
                              'Send bug reports or requests or recommendations for additional '
                              'features to scmatchtracker@gmail.com.\r\n\n',
                        ),
                        TextSpan(
                          text: 'Disclaimer\r\n',
                          style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.greenAccent
                                    : Constants.mtGreen,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                          ),
                        ),
                        TextSpan(
                          style: TextStyle(
                            fontSize: 18.0,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                          ),
                          text:
                              'The Steel Challenge Match Tracker app is not supported or '
                              'endorsed by or officially associated in any way '
                              'with the Steel Challenge Shooting Association (SCSA) or the '
                              'United States Practical Shooting Association (USPSA).',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
