// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_origin_timeouts.dart';
import 'vpc_origin_vpc_origin_endpoint_config.dart';

/// Input properties used for looking up and filtering VpcOrigin resources.
class const VpcOriginState({
  /// The VPC origin ARN.
  final pulumi.Input<String?>? arn,

  /// The current version of the origin.
  final pulumi.Input<String?>? etag,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<VpcOriginTimeouts?>? timeouts,

  /// The VPC origin endpoint configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<VpcOriginVpcOriginEndpointConfig?>?
  vpcOriginEndpointConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'etag': ?etag,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcOriginTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcOriginEndpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VpcOriginVpcOriginEndpointConfig,
            Map<String, dynamic>
          >(vpcOriginEndpointConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcOriginTimeouts.fromMap,
      ),
      vpcOriginEndpointConfig: pulumi.decodeOptionalObjectInput(
        map['vpcOriginEndpointConfig'],
        VpcOriginVpcOriginEndpointConfig.fromMap,
      ),
    );
  }
}
