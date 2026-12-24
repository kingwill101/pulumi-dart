// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxTestCaseLastTestResultConversationTurnVirtualAgentOutputTextResponse({
  /// A collection of text responses.
  final pulumi.Input<List<String>?>? texts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'texts': ?texts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      texts: pulumi.decodeOptionalInput(
        map['texts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
