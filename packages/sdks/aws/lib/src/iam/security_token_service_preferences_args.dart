// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_security_token_service_preferences_security_token_service_preferences_args_doc}
/// The set of arguments for SecurityTokenServicePreferences.
/// {@endtemplate}
/// {@macro pulumi_iam_security_token_service_preferences_security_token_service_preferences_args_doc}
class const SecurityTokenServicePreferencesArgs({
  /// The version of the STS global endpoint token. Valid values: `v1Token`, `v2Token`.
  required final pulumi.Input<String> globalEndpointTokenVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalEndpointTokenVersion': globalEndpointTokenVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalEndpointTokenVersion: pulumi.decodeInput(
        map['globalEndpointTokenVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
