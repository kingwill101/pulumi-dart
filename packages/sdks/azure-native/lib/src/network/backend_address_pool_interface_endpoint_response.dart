// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ipconfiguration_response.dart';
import 'sub_resource_response.dart';

/// Pool of backend IP addresses.
class const BackendAddressPoolInterfaceEndpointResponse({
  /// Gets collection of references to IP addresses defined in network interfaces.
  required final pulumi.Input<List<NetworkInterfaceIPConfigurationResponse>>
  backendIPConfigurations,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Gets load balancing rules that use this backend address pool.
  required final pulumi.Input<List<SubResourceResponse>> loadBalancingRules,

  /// Gets name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Gets outbound rules that use this backend address pool.
  required final pulumi.Input<SubResourceResponse> outboundRule,

  /// Gets outbound rules that use this backend address pool.
  required final pulumi.Input<List<SubResourceResponse>> outboundRules,

  /// Get provisioning state of the public IP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            backendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'id': ?id,
      'loadBalancingRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'outboundRule':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            outboundRule,
            (value) => value.toMap(),
          ),
      'outboundRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendIPConfigurations: pulumi.decodeInput(
        map['backendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancingRules: pulumi.decodeInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundRule: pulumi.decodeObjectInput(
        map['outboundRule'],
        SubResourceResponse.fromMap,
      ),
      outboundRules: pulumi.decodeInput(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
