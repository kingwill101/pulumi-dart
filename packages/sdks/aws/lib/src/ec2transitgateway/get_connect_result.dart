// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connect_filter.dart';

/// Result data returned by getConnect.
class const GetConnectResult({
  final List<GetConnectFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Tunnel protocol
  final String? protocol,
  final String? region,

  /// Key-value tags for the EC2 Transit Gateway Connect
  final Map<String, String>? tags,
  final String? transitGatewayConnectId,

  /// EC2 Transit Gateway identifier
  final String? transitGatewayId,

  /// The underlying VPC attachment
  final String? transportAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConnectFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'protocol': ?protocol,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayConnectId': ?transitGatewayConnectId,
      'transitGatewayId': ?transitGatewayId,
      'transportAttachmentId': ?transportAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetConnectFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayConnectId: pulumi.decodeOptional(
        map['transitGatewayConnectId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transportAttachmentId: pulumi.decodeOptional(
        map['transportAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
