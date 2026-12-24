// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_endpoint_service_filter.dart';

/// {@template pulumi_ec2_get_vpc_endpoint_service_get_vpc_endpoint_service_args_doc}
/// Arguments for getVpcEndpointService.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_endpoint_service_get_vpc_endpoint_service_args_doc}
class const GetVpcEndpointServiceArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetVpcEndpointServiceFilter>?>? filters,

  /// Common name of an AWS service (e.g., `s3`).
  final pulumi.Input<String?>? service,

  /// Service name that is specified when creating a VPC endpoint. For AWS services the service name is usually in the form `com.amazonaws.&lt;region&gt;.&lt;service&gt;` (the SageMaker AI Notebook service is an exception to this rule, the service name is in the form `aws.sagemaker.&lt;region&gt;.notebook`).
  final pulumi.Input<String?>? serviceName,

  /// AWS regions in which to look for services.
  final pulumi.Input<List<String>?>? serviceRegions,

  /// Service type, `Gateway` or `Interface`.
  final pulumi.Input<String?>? serviceType,

  /// Map of tags, each pair of which must exactly match a pair on the desired VPC Endpoint Service.
  ///
  /// &gt; **NOTE:** Specifying `service` will not work for non-AWS services or AWS services that don't follow the standard `serviceName` pattern of `com.amazonaws.&lt;region&gt;.&lt;service&gt;`.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcEndpointServiceFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcEndpointServiceFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'service': ?service,
      'serviceName': ?serviceName,
      'serviceRegions': ?serviceRegions,
      'serviceType': ?serviceType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcEndpointServiceFilter.fromMap),
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRegions: pulumi.decodeOptionalInput(
        map['serviceRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
