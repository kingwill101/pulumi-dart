// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_ip_filter_public_network_source.dart';
import 'get_bucket_ip_filter_vpc_network_source.dart';

class const GetBucketIpFilter({
  /// Whether to allow all service agents to access the bucket regardless of the IP filter configuration.
  required final pulumi.Input<bool> allowAllServiceAgentAccess,

  /// Whether to allow cross-org VPCs in the bucket's IP filter configuration.
  required final pulumi.Input<bool> allowCrossOrgVpcs,

  /// The mode of the IP filter. Valid values are 'Enabled' and 'Disabled'.
  required final pulumi.Input<String> mode,

  /// The public network IP address ranges that can access the bucket and its data.
  required final pulumi.Input<List<GetBucketIpFilterPublicNetworkSource>>
  publicNetworkSources,

  /// The list of VPC networks that can access the bucket.
  required final pulumi.Input<List<GetBucketIpFilterVpcNetworkSource>>
  vpcNetworkSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllServiceAgentAccess': allowAllServiceAgentAccess,
      'allowCrossOrgVpcs': allowCrossOrgVpcs,
      'mode': mode,
      'publicNetworkSources':
          pulumi.Input.mapInputValue<
            List<GetBucketIpFilterPublicNetworkSource>,
            List<Map<String, dynamic>>
          >(
            publicNetworkSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketIpFilterPublicNetworkSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcNetworkSources':
          pulumi.Input.mapInputValue<
            List<GetBucketIpFilterVpcNetworkSource>,
            List<Map<String, dynamic>>
          >(
            vpcNetworkSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketIpFilterVpcNetworkSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllServiceAgentAccess: pulumi.decodeInput(
        map['allowAllServiceAgentAccess'],
        pulumi.decodeBool,
      ),
      allowCrossOrgVpcs: pulumi.decodeInput(
        map['allowCrossOrgVpcs'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      publicNetworkSources: pulumi.decodeInput(
        map['publicNetworkSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketIpFilterPublicNetworkSource.fromMap,
        ),
      ),
      vpcNetworkSources: pulumi.decodeInput(
        map['vpcNetworkSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketIpFilterVpcNetworkSource.fromMap,
        ),
      ),
    );
  }
}
