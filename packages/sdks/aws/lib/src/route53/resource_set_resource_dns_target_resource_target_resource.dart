// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource_dns_target_resource_target_resource_nlb_resource.dart';
import 'resource_set_resource_dns_target_resource_target_resource_r53_resource.dart';

class const ResourceSetResourceDnsTargetResourceTargetResource({
  /// NLB resource a DNS Target Resource points to. Required if `r53Resource` is not set.
  final pulumi.Input<
    ResourceSetResourceDnsTargetResourceTargetResourceNlbResource?
  >?
  nlbResource,

  /// Route53 resource a DNS Target Resource record points to.
  final pulumi.Input<
    ResourceSetResourceDnsTargetResourceTargetResourceR53Resource?
  >?
  r53Resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nlbResource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetResourceDnsTargetResourceTargetResourceNlbResource,
            Map<String, dynamic>
          >(nlbResource, (value) => value.toMap()),
      'r53Resource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetResourceDnsTargetResourceTargetResourceR53Resource,
            Map<String, dynamic>
          >(r53Resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nlbResource: pulumi.decodeOptionalObjectInput(
        map['nlbResource'],
        ResourceSetResourceDnsTargetResourceTargetResourceNlbResource.fromMap,
      ),
      r53Resource: pulumi.decodeOptionalObjectInput(
        map['r53Resource'],
        ResourceSetResourceDnsTargetResourceTargetResourceR53Resource.fromMap,
      ),
    );
  }
}
