// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_token_validation_config_get_token_validation_config_args_doc}
/// Arguments for getTokenValidationConfig.
/// {@endtemplate}
/// {@macro pulumi_index_get_token_validation_config_get_token_validation_config_args_doc}
class const GetTokenValidationConfigArgs({
  /// UUID.
  required final pulumi.Input<String> configId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configId': configId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
