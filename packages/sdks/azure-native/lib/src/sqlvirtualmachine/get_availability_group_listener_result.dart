// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ag_configuration_response.dart';
import 'load_balancer_configuration_response.dart';
import 'multi_subnet_ip_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAvailabilityGroupListener.
class const GetAvailabilityGroupListenerResult({
  /// Availability Group configuration.
  final AgConfigurationResponse? availabilityGroupConfiguration,

  /// Name of the availability group.
  final String? availabilityGroupName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Create a default availability group if it does not exist.
  final bool? createDefaultAvailabilityGroupIfNotExist,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// List of load balancer configurations for an availability group listener.
  final List<LoadBalancerConfigurationResponse>? loadBalancerConfigurations,

  /// List of multi subnet IP configurations for an AG listener.
  final List<MultiSubnetIpConfigurationResponse>? multiSubnetIpConfigurations,

  /// The name of the resource
  final String? name,

  /// Listener port.
  final int? port,

  /// Provisioning state to track the async operation status.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupConfiguration': ?availabilityGroupConfiguration
          ?.toMap(),
      'availabilityGroupName': ?availabilityGroupName,
      'azureApiVersion': ?azureApiVersion,
      'createDefaultAvailabilityGroupIfNotExist':
          ?createDefaultAvailabilityGroupIfNotExist,
      'id': ?id,
      'loadBalancerConfigurations': ?switch (loadBalancerConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LoadBalancerConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'multiSubnetIpConfigurations': ?switch (multiSubnetIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MultiSubnetIpConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupConfiguration: pulumi.decodeNullableObject(
        map['availabilityGroupConfiguration'],
        AgConfigurationResponse.fromMap,
      ),
      availabilityGroupName: pulumi.decodeOptional(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createDefaultAvailabilityGroupIfNotExist: pulumi.decodeOptional(
        map['createDefaultAvailabilityGroupIfNotExist'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerConfigurations: pulumi.decodeOptional(
        map['loadBalancerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerConfigurationResponse.fromMap,
        ),
      ),
      multiSubnetIpConfigurations: pulumi.decodeOptional(
        map['multiSubnetIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          MultiSubnetIpConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
