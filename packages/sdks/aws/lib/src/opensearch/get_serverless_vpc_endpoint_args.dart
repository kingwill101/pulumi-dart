// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_opensearch_get_serverless_vpc_endpoint_get_serverless_vpc_endpoint_args_doc}
/// Arguments for getServerlessVpcEndpoint.
/// {@endtemplate}
/// {@macro pulumi_opensearch_get_serverless_vpc_endpoint_get_serverless_vpc_endpoint_args_doc}
class const GetServerlessVpcEndpointArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier of the endpoint.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'vpcEndpointId': vpcEndpointId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
