// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_configuration_response.dart';

/// ModernizeProject properties.
class const ModernizeProjectModelPropertiesResponse({
  /// MigrationConfiguration properties.
  final pulumi.Input<MigrationConfigurationResponse?>? migrationConfiguration,

  /// Gets or sets the provisioning state of the ModernizeProject.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the service endpoint.
  required final pulumi.Input<String> serviceEndpoint,

  /// Gets or sets the service resource Id.
  required final pulumi.Input<String> serviceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationConfigurationResponse,
            Map<String, dynamic>
          >(migrationConfiguration, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'serviceEndpoint': serviceEndpoint,
      'serviceResourceId': serviceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationConfiguration: pulumi.decodeOptionalObjectInput(
        map['migrationConfiguration'],
        MigrationConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
