// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_stacks_config_args_doc}
/// The set of arguments for Config.
/// {@endtemplate}
/// {@macro pulumi_api_stacks_config_args_doc}
class const ConfigArgs({
  /// Deprecated: this field is no longer used by the service. Stacks that use a service-backed configuration store all config (including secrets) in ESC, which uses its own encryption. New callers should omit this field.
  final pulumi.Input<String?>? encryptedKey,

  /// Deprecated: this field is no longer used by the service. Stacks that use a service-backed configuration store all config (including secrets) in ESC, which uses its own encryption. New callers should omit this field.
  final pulumi.Input<String?>? encryptionSalt,

  /// Reference to ESC environment to use as stack configuration.
  required final pulumi.Input<String> environment,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// Deprecated: this field is no longer used by the service. Stacks that use a service-backed configuration store all config (including secrets) in ESC, which uses its own encryption. New callers should omit this field.
  final pulumi.Input<String?>? secretsProvider,

  /// The stack name
  required final pulumi.Input<String> stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedKey': ?encryptedKey,
      'encryptionSalt': ?encryptionSalt,
      'environment': environment,
      'orgName': orgName,
      'projectName': projectName,
      'secretsProvider': ?secretsProvider,
      'stackName': stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedKey: pulumi.decodeOptionalInput(
        map['encryptedKey'],
        pulumi.decodeString,
      ),
      encryptionSalt: pulumi.decodeOptionalInput(
        map['encryptionSalt'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      secretsProvider: pulumi.decodeOptionalInput(
        map['secretsProvider'],
        pulumi.decodeString,
      ),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
    );
  }
}
