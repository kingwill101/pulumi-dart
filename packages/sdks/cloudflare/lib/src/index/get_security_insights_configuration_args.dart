// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_security_insights_configuration_get_security_insights_configuration_args_doc}
/// Arguments for getSecurityInsightsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_get_security_insights_configuration_get_security_insights_configuration_args_doc}
class GetSecurityInsightsConfigurationArgs {
  /// Identifier.
  final pulumi.Input<String> accountId;

  /// Creates a new [GetSecurityInsightsConfigurationArgs].
  /// [accountId] Identifier.
  const GetSecurityInsightsConfigurationArgs({
    required this.accountId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
    };
  }

  factory GetSecurityInsightsConfigurationArgs.fromMap(Map<String, dynamic> map) {
    return GetSecurityInsightsConfigurationArgs(
      accountId: pulumi.Input.fromValue(map['accountId'] as String),
    );
  }
}
