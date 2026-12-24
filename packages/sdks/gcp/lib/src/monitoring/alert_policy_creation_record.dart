// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyCreationRecord({
  /// (Output)
  /// When the change occurred.
  final pulumi.Input<String?>? mutateTime,

  /// (Output)
  /// The email address of the user making the change.
  final pulumi.Input<String?>? mutatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mutateTime': ?mutateTime,
      'mutatedBy': ?mutatedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mutateTime: pulumi.decodeOptionalInput(
        map['mutateTime'],
        pulumi.decodeString,
      ),
      mutatedBy: pulumi.decodeOptionalInput(
        map['mutatedBy'],
        pulumi.decodeString,
      ),
    );
  }
}
