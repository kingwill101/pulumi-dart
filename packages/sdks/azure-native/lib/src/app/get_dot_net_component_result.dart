// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dot_net_component_configuration_property_response.dart';
import 'dot_net_component_service_bind_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDotNetComponent.
class const GetDotNetComponentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of the .NET Component.
  final String? componentType,

  /// List of .NET Components configuration properties
  final List<DotNetComponentConfigurationPropertyResponse>? configurations,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the .NET Component.
  final String? provisioningState,

  /// List of .NET Components that are bound to the .NET component
  final List<DotNetComponentServiceBindResponse>? serviceBinds,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'componentType': ?componentType,
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DotNetComponentConfigurationPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceBinds': ?switch (serviceBinds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DotNetComponentServiceBindResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      componentType: pulumi.decodeOptional(
        map['componentType'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DotNetComponentConfigurationPropertyResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceBinds: pulumi.decodeOptional(
        map['serviceBinds'],
        (value) => pulumi.decodeObjectList(
          value,
          DotNetComponentServiceBindResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
