// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lbbackend_address_pool_resource_settings_response.dart';
import 'lbfrontend_ipconfiguration_resource_settings_response.dart';

/// Defines the load balancer resource settings.
class const LoadBalancerResourceSettingsResponse({
  /// Gets or sets the backend address pools of the load balancer.
  final pulumi.Input<List<LBBackendAddressPoolResourceSettingsResponse>?>?
  backendAddressPools,

  /// Gets or sets the frontend IP configurations of the load balancer.
  final pulumi.Input<List<LBFrontendIPConfigurationResourceSettingsResponse>?>?
  frontendIPConfigurations,

  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Network/loadBalancers'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets load balancer sku (Basic/Standard).
  final pulumi.Input<String?>? sku,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,

  /// Gets or sets the csv list of zones common for all frontend IP configurations. Note this is given
  /// precedence only if frontend IP configurations settings are not present.
  final pulumi.Input<String?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<LBBackendAddressPoolResourceSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  LBBackendAddressPoolResourceSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LBFrontendIPConfigurationResourceSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LBFrontendIPConfigurationResourceSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': resourceType,
      'sku': ?sku,
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          LBBackendAddressPoolResourceSettingsResponse.fromMap,
        ),
      ),
      frontendIPConfigurations: pulumi.decodeOptionalInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LBFrontendIPConfigurationResourceSettingsResponse.fromMap,
        ),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroupName: pulumi.decodeOptionalInput(
        map['targetResourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeOptionalInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(map['zones'], pulumi.decodeString),
    );
  }
}
