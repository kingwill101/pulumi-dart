// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamHttpEndpointConfigurationSecretsManagerConfiguration({
  /// Enables or disables the Secrets Manager configuration.
  final pulumi.Input<bool?>? enabled,

  /// ARN of the role the stream assumes.
  final pulumi.Input<String?>? roleArn,

  /// ARN of the Secrets Manager secret. This value is required if `enabled` is true.
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'roleArn': ?roleArn,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
