// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connect_filter.dart';

/// {@template pulumi_ec2transitgateway_get_connect_get_connect_args_doc}
/// Arguments for getConnect.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_connect_get_connect_args_doc}
class const GetConnectArgs({
  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetConnectFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Connect
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the EC2 Transit Gateway Connect.
  final pulumi.Input<String?>? transitGatewayConnectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetConnectFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetConnectFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'tags': ?tags,
      'transitGatewayConnectId': ?transitGatewayConnectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetConnectFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayConnectId: pulumi.decodeOptionalInput(
        map['transitGatewayConnectId'],
        pulumi.decodeString,
      ),
    );
  }
}
