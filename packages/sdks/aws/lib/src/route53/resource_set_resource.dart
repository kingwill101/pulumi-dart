// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource_dns_target_resource.dart';

class const ResourceSetResource({
  final pulumi.Input<String?>? componentId,

  /// Component for DNS/Routing Control Readiness Checks.
  final pulumi.Input<ResourceSetResourceDnsTargetResource?>? dnsTargetResource,

  /// Recovery group ARN or cell ARN that contains this resource set.
  final pulumi.Input<List<String>?>? readinessScopes,

  /// ARN of the resource.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'dnsTargetResource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetResourceDnsTargetResource,
            Map<String, dynamic>
          >(dnsTargetResource, (value) => value.toMap()),
      'readinessScopes': ?readinessScopes,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      dnsTargetResource: pulumi.decodeOptionalObjectInput(
        map['dnsTargetResource'],
        ResourceSetResourceDnsTargetResource.fromMap,
      ),
      readinessScopes: pulumi.decodeOptionalInput(
        map['readinessScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
