// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_internet_gateway_attachment.dart';
import 'get_internet_gateway_filter.dart';

/// Result data returned by getInternetGateway.
class const GetInternetGatewayResult({
  /// ARN of the Internet Gateway.
  final String? arn,
  final List<GetInternetGatewayAttachment>? attachments,
  final List<GetInternetGatewayFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? internetGatewayId,

  /// ID of the AWS account that owns the internet gateway.
  final String? ownerId,
  final String? region,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachments': ?switch (attachments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInternetGatewayAttachment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInternetGatewayFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'internetGatewayId': ?internetGatewayId,
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      attachments: pulumi.decodeOptional(
        map['attachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInternetGatewayAttachment.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetInternetGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internetGatewayId: pulumi.decodeOptional(
        map['internetGatewayId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
