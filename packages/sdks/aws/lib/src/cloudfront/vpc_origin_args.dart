// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_origin_timeouts.dart';
import 'vpc_origin_vpc_origin_endpoint_config.dart';

/// {@template pulumi_cloudfront_vpc_origin_vpc_origin_args_doc}
/// The set of arguments for VpcOrigin.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_vpc_origin_vpc_origin_args_doc}
class const VpcOriginArgs({
  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<VpcOriginTimeouts?>? timeouts,

  /// The VPC origin endpoint configuration.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<VpcOriginVpcOriginEndpointConfig>
  vpcOriginEndpointConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcOriginTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcOriginEndpointConfig':
          pulumi.Input.mapInputValue<
            VpcOriginVpcOriginEndpointConfig,
            Map<String, dynamic>
          >(vpcOriginEndpointConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcOriginTimeouts.fromMap,
      ),
      vpcOriginEndpointConfig: pulumi.decodeObjectInput(
        map['vpcOriginEndpointConfig'],
        VpcOriginVpcOriginEndpointConfig.fromMap,
      ),
    );
  }
}
