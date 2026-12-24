// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'direct_connection.dart';
import 'sub_resource.dart';

/// The properties that define a direct peering.
class const PeeringPropertiesDirect({
  /// The set of connections that constitute a direct peering.
  final pulumi.Input<List<DirectConnection>?>? connections,

  /// The type of direct peering.
  final pulumi.Input<dynamic>? directPeeringType,

  /// The reference of the peer ASN.
  final pulumi.Input<SubResource?>? peerAsn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<DirectConnection, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'directPeeringType': ?directPeeringType,
      'peerAsn':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(peerAsn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(value, DirectConnection.fromMap),
      ),
      directPeeringType: pulumi.decodeOptionalInput(
        map['directPeeringType'],
        (value) => value,
      ),
      peerAsn: pulumi.decodeOptionalObjectInput(
        map['peerAsn'],
        SubResource.fromMap,
      ),
    );
  }
}
