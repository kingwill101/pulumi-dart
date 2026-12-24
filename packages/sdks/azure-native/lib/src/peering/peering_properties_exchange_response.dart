// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exchange_connection_response.dart';
import 'sub_resource_response.dart';

/// The properties that define an exchange peering.
class const PeeringPropertiesExchangeResponse({
  /// The set of connections that constitute an exchange peering.
  final pulumi.Input<List<ExchangeConnectionResponse>?>? connections,

  /// The reference of the peer ASN.
  final pulumi.Input<SubResourceResponse?>? peerAsn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExchangeConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ExchangeConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'peerAsn':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(peerAsn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) =>
            pulumi.decodeObjectList(value, ExchangeConnectionResponse.fromMap),
      ),
      peerAsn: pulumi.decodeOptionalObjectInput(
        map['peerAsn'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
