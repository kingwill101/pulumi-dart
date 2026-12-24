// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_endpoint_filter.dart';

/// {@template pulumi_ec2_get_vpc_endpoint_get_vpc_endpoint_args_doc}
/// Arguments for getVpcEndpoint.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_endpoint_get_vpc_endpoint_args_doc}
class const GetVpcEndpointArgs({
  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpcEndpointFilter>?>? filters,

  /// ID of the specific VPC Endpoint to retrieve.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service name of the specific VPC Endpoint to retrieve. For AWS services the service name is usually in the form `com.amazonaws.&lt;region&gt;.&lt;service&gt;` (the SageMaker AI Notebook service is an exception to this rule, the service name is in the form `aws.sagemaker.&lt;region&gt;.notebook`).
  final pulumi.Input<String?>? serviceName,

  /// AWS region of the VPC Endpoint Service. Applicable for endpoints of type `Interface`.
  final pulumi.Input<String?>? serviceRegion,

  /// State of the specific VPC Endpoint to retrieve.
  final pulumi.Input<String?>? state,

  /// Map of tags, each pair of which must exactly match a pair on the specific VPC Endpoint to retrieve.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC Endpoint type. Valid values are `Interface`, `Gateway`, `GatewayLoadBalancer`, `Resource`, `ServiceNetwork`, and `Tunnel`.
  final pulumi.Input<String?>? vpcEndpointType,

  /// ID of the VPC in which the specific VPC Endpoint is used.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcEndpointFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcEndpointFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'region': ?region,
      'serviceName': ?serviceName,
      'serviceRegion': ?serviceRegion,
      'state': ?state,
      'tags': ?tags,
      'vpcEndpointType': ?vpcEndpointType,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcEndpointFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRegion: pulumi.decodeOptionalInput(
        map['serviceRegion'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcEndpointType: pulumi.decodeOptionalInput(
        map['vpcEndpointType'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
