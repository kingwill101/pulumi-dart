// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxTestCaseLastTestResultConversationTurnVirtualAgentOutputDifference({
  /// A human readable description of the diff, showing the actual output vs expected output.
  final pulumi.Input<String?>? description,

  /// The type of diff.
  /// * INTENT: The intent.
  /// * PAGE: The page.
  /// * PARAMETERS: The parameters.
  /// * UTTERANCE: The message utterance.
  /// * FLOW: The flow.
  /// Possible values are: `INTENT`, `PAGE`, `PARAMETERS`, `UTTERANCE`, `FLOW`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
