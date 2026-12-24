// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a change made to a configuration.
class const MutationRecordResponse({
  /// When the change occurred.
  required final pulumi.Input<String> mutateTime,

  /// The email address of the user making the change.
  required final pulumi.Input<String> mutatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mutateTime': mutateTime, 'mutatedBy': mutatedBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mutateTime: pulumi.decodeInput(map['mutateTime'], pulumi.decodeString),
      mutatedBy: pulumi.decodeInput(map['mutatedBy'], pulumi.decodeString),
    );
  }
}
