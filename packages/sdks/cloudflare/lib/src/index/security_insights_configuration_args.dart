// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_security_insights_configuration_security_insights_configuration_args_doc}
/// The set of arguments for SecurityInsightsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_security_insights_configuration_security_insights_configuration_args_doc}
class const SecurityInsightsConfigurationArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Enable or disable scans for the account.
  required final pulumi.Input<bool> scansEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'scansEnabled': scansEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      scansEnabled: pulumi.decodeInput(map['scansEnabled'], pulumi.decodeBool),
    );
  }
}
