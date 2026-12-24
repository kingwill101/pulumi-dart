// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secrets_management_settings_response.dart';

/// The OS profile of the machines in the pool.
class const OsProfileResponse({
  /// Determines how the service should be run. By default, this will be set to Service.
  final pulumi.Input<String?>? logonType,

  /// The secret management settings of the machines in the pool.
  final pulumi.Input<SecretsManagementSettingsResponse?>?
  secretsManagementSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logonType': ?logonType,
      'secretsManagementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecretsManagementSettingsResponse,
            Map<String, dynamic>
          >(secretsManagementSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logonType: pulumi.decodeOptionalInput(
        map['logonType'],
        pulumi.decodeString,
      ),
      secretsManagementSettings: pulumi.decodeOptionalObjectInput(
        map['secretsManagementSettings'],
        SecretsManagementSettingsResponse.fromMap,
      ),
    );
  }
}
