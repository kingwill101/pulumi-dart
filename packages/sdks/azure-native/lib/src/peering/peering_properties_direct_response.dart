// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'direct_connection_response.dart';
import 'sub_resource_response.dart';

/// The properties that define a direct peering.
class const PeeringPropertiesDirectResponse({
  /// The set of connections that constitute a direct peering.
  final pulumi.Input<List<DirectConnectionResponse>?>? connections,

  /// The type of direct peering.
  final pulumi.Input<String?>? directPeeringType,

  /// The reference of the peer ASN.
  final pulumi.Input<SubResourceResponse?>? peerAsn,

  /// The flag that indicates whether or not the peering is used for peering service.
  required final pulumi.Input<bool> useForPeeringService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  DirectConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'directPeeringType': ?directPeeringType,
      'peerAsn':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(peerAsn, (value) => value.toMap()),
      'useForPeeringService': useForPeeringService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) =>
            pulumi.decodeObjectList(value, DirectConnectionResponse.fromMap),
      ),
      directPeeringType: pulumi.decodeOptionalInput(
        map['directPeeringType'],
        pulumi.decodeString,
      ),
      peerAsn: pulumi.decodeOptionalObjectInput(
        map['peerAsn'],
        SubResourceResponse.fromMap,
      ),
      useForPeeringService: pulumi.decodeInput(
        map['useForPeeringService'],
        pulumi.decodeBool,
      ),
    );
  }
}
