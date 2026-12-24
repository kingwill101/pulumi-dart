// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environment_properties.dart';
import 'integration_service_environment_sku.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_logic_integration_service_environment_args_doc}
/// The set of arguments for IntegrationServiceEnvironment.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_service_environment_args_doc}
class const IntegrationServiceEnvironmentArgs({
  /// Managed service identity properties.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The integration service environment name.
  final pulumi.Input<String?>? integrationServiceEnvironmentName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The integration service environment properties.
  final pulumi.Input<IntegrationServiceEnvironmentProperties?>? properties,

  /// The resource group.
  required final pulumi.Input<String> resourceGroup,

  /// The sku.
  final pulumi.Input<IntegrationServiceEnvironmentSku?>? sku,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'integrationServiceEnvironmentName': ?integrationServiceEnvironmentName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroup': resourceGroup,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmentSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      integrationServiceEnvironmentName: pulumi.decodeOptionalInput(
        map['integrationServiceEnvironmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IntegrationServiceEnvironmentProperties.fromMap,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        IntegrationServiceEnvironmentSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
