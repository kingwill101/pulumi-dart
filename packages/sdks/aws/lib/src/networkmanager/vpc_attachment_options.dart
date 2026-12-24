// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcAttachmentOptions({
  /// Whether to enable appliance mode support. If enabled, traffic flow between a source and destination use the same Availability Zone for the VPC attachment for the lifetime of that flow. If the VPC attachment is pending acceptance, changing this value will recreate the resource.
  final pulumi.Input<bool?>? applianceModeSupport,

  /// Whether to enable DNS support. If the VPC attachment is pending acceptance, changing this value will recreate the resource.
  final pulumi.Input<bool?>? dnsSupport,

  /// Whether to enable IPv6 support. If the VPC attachment is pending acceptance, changing this value will recreate the resource.
  final pulumi.Input<bool?>? ipv6Support,

  /// Whether to enable security group referencing support for this VPC attachment. The default is `true`. However, at the core network policy-level the default is set to `false`. If the VPC attachment is pending acceptance, changing this value will recreate the resource.
  final pulumi.Input<bool?>? securityGroupReferencingSupport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceModeSupport': ?applianceModeSupport,
      'dnsSupport': ?dnsSupport,
      'ipv6Support': ?ipv6Support,
      'securityGroupReferencingSupport': ?securityGroupReferencingSupport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceModeSupport: pulumi.decodeOptionalInput(
        map['applianceModeSupport'],
        pulumi.decodeBool,
      ),
      dnsSupport: pulumi.decodeOptionalInput(
        map['dnsSupport'],
        pulumi.decodeBool,
      ),
      ipv6Support: pulumi.decodeOptionalInput(
        map['ipv6Support'],
        pulumi.decodeBool,
      ),
      securityGroupReferencingSupport: pulumi.decodeOptionalInput(
        map['securityGroupReferencingSupport'],
        pulumi.decodeBool,
      ),
    );
  }
}
