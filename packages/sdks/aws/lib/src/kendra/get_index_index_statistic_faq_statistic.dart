// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexIndexStatisticFaqStatistic({
  /// Total number of FAQ questions and answers contained in the index.
  required final pulumi.Input<int> indexedQuestionAnswersCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexedQuestionAnswersCount': indexedQuestionAnswersCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexedQuestionAnswersCount: pulumi.decodeInput(
        map['indexedQuestionAnswersCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
