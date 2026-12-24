// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityInsightsConfiguration resources.
class const SecurityInsightsConfigurationState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Enable or disable scans for the account.
  final pulumi.Input<bool?>? scansEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'scansEnabled': ?scansEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      scansEnabled: pulumi.decodeOptionalInput(
        map['scansEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
