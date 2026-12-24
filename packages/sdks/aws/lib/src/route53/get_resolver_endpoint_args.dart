// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_endpoint_filter.dart';

/// {@template pulumi_route53_get_resolver_endpoint_get_resolver_endpoint_args_doc}
/// Arguments for getResolverEndpoint.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_endpoint_get_resolver_endpoint_args_doc}
class const GetResolverEndpointArgs({
  /// One or more name/value pairs to use as filters. There are
  /// several valid keys, for a full reference, check out
  /// [Route53resolver Filter value in the AWS API reference](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_Filter.html).
  final pulumi.Input<List<GetResolverEndpointFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Route53 Resolver Endpoint.
  final pulumi.Input<String?>? resolverEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetResolverEndpointFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetResolverEndpointFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResolverEndpointFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptionalInput(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
