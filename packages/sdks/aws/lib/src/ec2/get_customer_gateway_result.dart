// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_customer_gateway_filter.dart';

/// Result data returned by getCustomerGateway.
class const GetCustomerGatewayResult({
  /// ARN of the customer gateway.
  final String? arn,

  /// Gateway's Border Gateway Protocol (BGP) Autonomous System Number (ASN).
  final int? bgpAsn,

  /// Gateway's Border Gateway Protocol (BGP) Autonomous System Number (ASN).
  final int? bgpAsnExtended,

  /// ARN for the customer gateway certificate.
  final String? certificateArn,

  /// Name for the customer gateway device.
  final String? deviceName,
  final List<GetCustomerGatewayFilter>? filters,
  final String? id,

  /// IP address of the gateway's Internet-routable external interface.
  final String? ipAddress,
  final String? region,

  /// Map of key-value pairs assigned to the gateway.
  final Map<String, String>? tags,

  /// Type of customer gateway. The only type AWS supports at this time is "ipsec.1".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bgpAsn': ?bgpAsn,
      'bgpAsnExtended': ?bgpAsnExtended,
      'certificateArn': ?certificateArn,
      'deviceName': ?deviceName,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomerGatewayFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bgpAsn: pulumi.decodeOptional(map['bgpAsn'], pulumi.decodeInt),
      bgpAsnExtended: pulumi.decodeOptional(
        map['bgpAsnExtended'],
        pulumi.decodeInt,
      ),
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeOptional(map['deviceName'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetCustomerGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
