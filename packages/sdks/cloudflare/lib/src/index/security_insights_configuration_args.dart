// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_security_insights_configuration_security_insights_configuration_args_doc}
/// The set of arguments for SecurityInsightsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_security_insights_configuration_security_insights_configuration_args_doc}
class SecurityInsightsConfigurationArgs {
  /// Identifier.
  final pulumi.Input<String> accountId;
  /// Enable or disable scans for the account.
  final pulumi.Input<bool> scansEnabled;

  /// Creates a new [SecurityInsightsConfigurationArgs].
  /// [accountId] Identifier.
  /// [scansEnabled] Enable or disable scans for the account.
  const SecurityInsightsConfigurationArgs({
    required this.accountId,
    required this.scansEnabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'scansEnabled': scansEnabled,
    };
  }

  factory SecurityInsightsConfigurationArgs.fromMap(Map<String, dynamic> map) {
    return SecurityInsightsConfigurationArgs(
      accountId: pulumi.Input.fromValue(map['accountId'] as String),
      scansEnabled: pulumi.Input.fromValue(map['scansEnabled'] as bool),
    );
  }
}
