// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EndpointConfiguration
class const EndpointConfigurationResponse({
  /// A list of endpoint types of an API (RestApi) or its custom domain name (DomainName). For an edge-optimized API and its custom domain name, the endpoint type is ``'EDGE'``. For a regional API and its custom domain name, the endpoint type is ``REGIONAL``. For a private API, the endpoint type is ``PRIVATE``.
  final pulumi.Input<List<String>?>? types,

  /// A list of VpcEndpointIds of an API (RestApi) against which to create Route53 ALIASes. It is only supported for ``PRIVATE`` endpoint type.
  final pulumi.Input<List<String>?>? vpcEndpointIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'types': ?types,
      'vpcEndpointIds': ?vpcEndpointIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpointIds: pulumi.decodeOptionalInput(
        map['vpcEndpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
