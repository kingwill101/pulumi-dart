// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_configuration_encryption_configuration.dart';

/// Input properties used for looking up and filtering SecurityConfiguration resources.
class const SecurityConfigurationState({
  /// Configuration block containing encryption configuration. Detailed below.
  final pulumi.Input<SecurityConfigurationEncryptionConfiguration?>?
  encryptionConfiguration,

  /// Name of the security configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityConfigurationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        SecurityConfigurationEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
