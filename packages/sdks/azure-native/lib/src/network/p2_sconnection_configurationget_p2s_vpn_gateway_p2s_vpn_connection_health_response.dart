// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'routing_configurationget_p2s_vpn_gateway_p2s_vpn_connection_health_response.dart';
import 'sub_resource_response.dart';
import 'vpn_server_configuration_policy_group_response.dart';

/// P2SConnectionConfiguration Resource.
class const P2SConnectionConfigurationgetP2sVpnGatewayP2sVpnConnectionHealthResponse({
  /// List of Configuration Policy Groups that this P2SConnectionConfiguration is attached to.
  required final pulumi.Input<List<SubResourceResponse>>
  configurationPolicyGroupAssociations,

  /// Flag indicating whether the enable internet security flag is turned on for the P2S Connections or not.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// List of previous Configuration Policy Groups that this P2SConnectionConfiguration was attached to.
  required final pulumi.Input<List<VpnServerConfigurationPolicyGroupResponse>>
  previousConfigurationPolicyGroupAssociations,

  /// The provisioning state of the P2SConnectionConfiguration resource.
  required final pulumi.Input<String> provisioningState,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<
    RoutingConfigurationgetP2sVpnGatewayP2sVpnConnectionHealthResponse?
  >?
  routingConfiguration,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  final pulumi.Input<AddressSpaceResponse?>? vpnClientAddressPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationPolicyGroupAssociations':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            configurationPolicyGroupAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableInternetSecurity': ?enableInternetSecurity,
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'previousConfigurationPolicyGroupAssociations':
          pulumi.Input.mapInputValue<
            List<VpnServerConfigurationPolicyGroupResponse>,
            List<Map<String, dynamic>>
          >(
            previousConfigurationPolicyGroupAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfigurationgetP2sVpnGatewayP2sVpnConnectionHealthResponse,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'vpnClientAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationPolicyGroupAssociations: pulumi.decodeInput(
        map['configurationPolicyGroupAssociations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previousConfigurationPolicyGroupAssociations: pulumi.decodeInput(
        map['previousConfigurationPolicyGroupAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfigurationgetP2sVpnGatewayP2sVpnConnectionHealthResponse
            .fromMap,
      ),
      vpnClientAddressPool: pulumi.decodeOptionalObjectInput(
        map['vpnClientAddressPool'],
        AddressSpaceResponse.fromMap,
      ),
    );
  }
}
