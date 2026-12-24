// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_ssis_express_custom_setup_command_key_key_vault_password.dart';

class const IntegrationRuntimeSsisExpressCustomSetupCommandKey({
  /// A `keyVaultSecretReference` block as defined below.
  final pulumi.Input<
    IntegrationRuntimeSsisExpressCustomSetupCommandKeyKeyVaultPassword?
  >?
  keyVaultPassword,

  /// The password for the target device.
  final pulumi.Input<String?>? password,

  /// The target computer or domain name.
  required final pulumi.Input<String> targetName,

  /// The username for the target device.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultPassword':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisExpressCustomSetupCommandKeyKeyVaultPassword,
            Map<String, dynamic>
          >(keyVaultPassword, (value) => value.toMap()),
      'password': ?password,
      'targetName': targetName,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultPassword: pulumi.decodeOptionalObjectInput(
        map['keyVaultPassword'],
        IntegrationRuntimeSsisExpressCustomSetupCommandKeyKeyVaultPassword
            .fromMap,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
