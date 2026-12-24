// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionArchive({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// Identifier of the archive.
  required final pulumi.Input<String> targetArchive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'targetArchive': targetArchive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      targetArchive: pulumi.decodeInput(
        map['targetArchive'],
        pulumi.decodeString,
      ),
    );
  }
}
