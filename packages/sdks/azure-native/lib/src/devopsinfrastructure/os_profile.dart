// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secrets_management_settings.dart';

/// The OS profile of the machines in the pool.
class const OsProfile({
  /// Determines how the service should be run. By default, this will be set to Service.
  final pulumi.Input<dynamic>? logonType,

  /// The secret management settings of the machines in the pool.
  final pulumi.Input<SecretsManagementSettings?>? secretsManagementSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logonType': ?logonType,
      'secretsManagementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecretsManagementSettings,
            Map<String, dynamic>
          >(secretsManagementSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logonType: pulumi.decodeOptionalInput(map['logonType'], (value) => value),
      secretsManagementSettings: pulumi.decodeOptionalObjectInput(
        map['secretsManagementSettings'],
        SecretsManagementSettings.fromMap,
      ),
    );
  }
}
