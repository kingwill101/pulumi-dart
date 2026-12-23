// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityInsightsConfiguration resources.
class SecurityInsightsConfigurationState {
  /// Identifier.
  final pulumi.Input<String?>? accountId;
  /// Enable or disable scans for the account.
  final pulumi.Input<bool?>? scansEnabled;

  /// Creates a new [SecurityInsightsConfigurationState].
  /// [accountId] Identifier.
  /// [scansEnabled] Enable or disable scans for the account.
  const SecurityInsightsConfigurationState({
    this.accountId,
    this.scansEnabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'scansEnabled': ?scansEnabled,
    };
  }

  factory SecurityInsightsConfigurationState.fromMap(Map<String, dynamic> map) {
    return SecurityInsightsConfigurationState(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      scansEnabled: (() { final guardedValue = map['scansEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
