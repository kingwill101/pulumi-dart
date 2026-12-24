// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Human Review information of the document.
class const GoogleCloudDocumentaiV1DocumentRevisionHumanReview({
  /// Human review state. e.g. `requested`, `succeeded`, `rejected`.
  final pulumi.Input<String?>? state,

  /// A message providing more details about the current state of processing. For example, the rejection reason when the state is `rejected`.
  final pulumi.Input<String?>? stateMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': ?state, 'stateMessage': ?stateMessage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
