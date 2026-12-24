// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';
import 'scheduler_sku_response.dart';

/// Details of the Scheduler
class const SchedulerPropertiesResponse({
  /// URL of the durable task scheduler
  required final pulumi.Input<String> endpoint,

  /// IP allow list for durable task scheduler. Values can be IPv4, IPv6 or CIDR
  required final pulumi.Input<List<String>> ipAllowlist,

  /// The private endpoints exposed by this resource
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The status of the last operation
  required final pulumi.Input<String> provisioningState,

  /// Allow or disallow public network access to durable task scheduler
  final pulumi.Input<String?>? publicNetworkAccess,

  /// SKU of the durable task scheduler
  required final pulumi.Input<SchedulerSkuResponse> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'ipAllowlist': ipAllowlist,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku':
          pulumi.Input.mapInputValue<
            SchedulerSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      ipAllowlist: pulumi.decodeInput(
        map['ipAllowlist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], SchedulerSkuResponse.fromMap),
    );
  }
}
