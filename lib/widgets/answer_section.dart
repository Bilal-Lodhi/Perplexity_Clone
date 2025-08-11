import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:perplexity_clone/services/chat_web_service.dart';
import 'package:perplexity_clone/theme/colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AnswerSection extends StatefulWidget {
  const AnswerSection({super.key});

  @override
  State<AnswerSection> createState() => _AnswerSectionState();
}

class _AnswerSectionState extends State<AnswerSection> {
  bool isLoading = true;
  String fullResponse = '''
  The most recent detailed score available for an India vs Pakistan match is from the ICC Champions Trophy 2025 match held on February 23, 2025. In this match:

- Pakistan batted first and scored 241 runs all out in 49.4 overs. Key contributors were Saud Shakeel with 62 runs and Mohammad Rizwan with 46 runs. Pakistan's bowling saw Kuldeep Yadav taking 3 wickets for 40 runs, and Hardik Pandya taking 2 wickets.[2][6][10]

- India chased down the target with 244 runs for 4 wickets in 42.3 overs, winning by 6 wickets with more than seven overs to spare. Virat Kohli scored an unbeaten 100 runs off 111 balls, and Shreyas Iyer contributed 56 runs. India's bowling included effective spells from Kuldeep Yadav and Hardik Pandya, among others.[6][10][2]

- This victory placed India at the top of the points table and secured their place in the semifinals, while Pakistan faced difficulty progressing in the tournament.[2]

There is no updated score from today, August 9, 2025, available for an India vs Pakistan match. If you want details about a live or more recent match, please specify the exact tournament or format or check live score resources. The search results presently mostly refer to past matches including T20 World Cup 2024 and other series but not a current India vs Pakistan game on this exact date.[1][4][7]

[1] https://www.youtube.com/watch?v=aG7lPtcuuAY
[2] https://www.jagranjosh.com/general-knowledge/icc-champions-trophy-2025-who-won-yesterday-match-india-vs-pakistan-1740334027-1
[3] https://www.cricbuzz.com/live-cricket-scores/112420/pak-vs-ind-5th-match-group-a-icc-champions-trophy-2025
[4] https://sports.ndtv.com/cricket/ind-vs-pak-scorecard-live-cricket-score-icc-men-s-t20-world-cup-2024-match-19-inpk06092024239621
[5] https://en.wikipedia.org/wiki/Indian_cricket_team_in_Pakistan_in_2005%E2%80%9306
[6] https://www.espncricinfo.com/series/icc-champions-trophy-2024-25-1459031/india-vs-pakistan-5th-match-group-a-1466418/live-cricket-score
[7] https://www.espncricinfo.com/series/men-s-t20-asia-cup-2025-1496919/india-vs-pakistan-6th-match-group-a-1496925/live-cricket-score
[8] https://www.espncricinfo.com/records/headtohead/team-highest-innings-totals/india-pakistan-6vs7/one-day-internationals-2
[9] https://www.espncricinfo.com/records/headtohead/team-highest-innings-totals/india-pakistan-6vs7/twenty20-matches-6
[10] https://www.espncricinfo.com/series/icc-champions-trophy-2024-25-1459031/india-vs-pakistan-5th-match-group-a-1466418/full-scorecard
''';
  @override
  void initState() {
    super.initState();
    ChatWebService().contentStream.listen((data) {
      if (isLoading) {
        fullResponse = "";
      }
      setState(() {
        fullResponse += data['data'];
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Perplexity",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            duration: const Duration(seconds: 2), // controls wave speed
          ),
          child: Markdown(
            data: fullResponse,
            shrinkWrap: true,
            styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))
                .copyWith(
                  codeblockDecoration: BoxDecoration(
                    color: AppColors.cardColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  code: const TextStyle(fontSize: 16),
                ),
          ),
        ),
      ],
    );
  }
}
