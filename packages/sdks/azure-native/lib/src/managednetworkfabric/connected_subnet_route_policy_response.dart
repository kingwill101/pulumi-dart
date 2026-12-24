// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'l3_export_route_policy_response.dart';

/// Connected Subnet Route Policy properties.
class const ConnectedSubnetRoutePolicyResponse({
  /// Array of ARM Resource ID of the RoutePolicies.
  final pulumi.Input<L3ExportRoutePolicyResponse?>? exportRoutePolicy,

  /// ARM Resource ID of the Route Policy. This is used for the backward compatibility.
  final pulumi.Input<String?>? exportRoutePolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            L3ExportRoutePolicyResponse,
            Map<String, dynamic>
          >(exportRoutePolicy, (value) => value.toMap()),
      'exportRoutePolicyId': ?exportRoutePolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['exportRoutePolicy'],
        L3ExportRoutePolicyResponse.fromMap,
      ),
      exportRoutePolicyId: pulumi.decodeOptionalInput(
        map['exportRoutePolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
