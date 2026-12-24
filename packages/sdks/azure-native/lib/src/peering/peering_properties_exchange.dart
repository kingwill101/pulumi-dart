// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exchange_connection.dart';
import 'sub_resource.dart';

/// The properties that define an exchange peering.
class const PeeringPropertiesExchange({
  /// The set of connections that constitute an exchange peering.
  final pulumi.Input<List<ExchangeConnection>?>? connections,

  /// The reference of the peer ASN.
  final pulumi.Input<SubResource?>? peerAsn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExchangeConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ExchangeConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        (value) => pulumi.decodeObjectList(value, ExchangeConnection.fromMap),
      ),
      peerAsn: pulumi.decodeOptionalObjectInput(
        map['peerAsn'],
        SubResource.fromMap,
      ),
    );
  }
}
