// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_configuration_encryption_configuration.dart';

/// {@template pulumi_glue_security_configuration_security_configuration_args_doc}
/// The set of arguments for SecurityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_glue_security_configuration_security_configuration_args_doc}
class const SecurityConfigurationArgs({
  /// Configuration block containing encryption configuration. Detailed below.
  required final pulumi.Input<SecurityConfigurationEncryptionConfiguration>
  encryptionConfiguration,

  /// Name of the security configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          pulumi.Input.mapInputValue<
            SecurityConfigurationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeObjectInput(
        map['encryptionConfiguration'],
        SecurityConfigurationEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
