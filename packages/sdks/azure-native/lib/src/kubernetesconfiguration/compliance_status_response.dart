// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compliance Status details
class const ComplianceStatusResponse({
  /// The compliance state of the configuration.
  required final pulumi.Input<String> complianceState,

  /// Datetime the configuration was last applied.
  final pulumi.Input<String?>? lastConfigApplied,

  /// Message from when the configuration was applied.
  final pulumi.Input<String?>? message,

  /// Level of the message.
  final pulumi.Input<String?>? messageLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceState': complianceState,
      'lastConfigApplied': ?lastConfigApplied,
      'message': ?message,
      'messageLevel': ?messageLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceState: pulumi.decodeInput(
        map['complianceState'],
        pulumi.decodeString,
      ),
      lastConfigApplied: pulumi.decodeOptionalInput(
        map['lastConfigApplied'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      messageLevel: pulumi.decodeOptionalInput(
        map['messageLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
