// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_filter.dart';

/// {@template pulumi_ec2clientvpn_get_endpoint_get_endpoint_args_doc}
/// Arguments for getEndpoint.
/// {@endtemplate}
/// {@macro pulumi_ec2clientvpn_get_endpoint_get_endpoint_args_doc}
class const GetEndpointArgs({
  /// ID of the Client VPN endpoint.
  final pulumi.Input<String?>? clientVpnEndpointId,

  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetEndpointFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags, each pair of which must exactly match a pair on the desired endpoint.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientVpnEndpointId': ?clientVpnEndpointId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetEndpointFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetEndpointFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientVpnEndpointId: pulumi.decodeOptionalInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetEndpointFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
