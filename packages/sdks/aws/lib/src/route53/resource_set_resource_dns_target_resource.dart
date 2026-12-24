// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource_dns_target_resource_target_resource.dart';

class const ResourceSetResourceDnsTargetResource({
  /// DNS Name that acts as the ingress point to a portion of application.
  required final pulumi.Input<String> domainName,

  /// Hosted Zone ARN that contains the DNS record with the provided name of target resource.
  final pulumi.Input<String?>? hostedZoneArn,

  /// Route53 record set ID to uniquely identify a record given a `domainName` and a `recordType`.
  final pulumi.Input<String?>? recordSetId,

  /// Type of DNS Record of target resource.
  final pulumi.Input<String?>? recordType,

  /// Target resource the R53 record specified with the above params points to.
  final pulumi.Input<ResourceSetResourceDnsTargetResourceTargetResource?>?
  targetResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'hostedZoneArn': ?hostedZoneArn,
      'recordSetId': ?recordSetId,
      'recordType': ?recordType,
      'targetResource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetResourceDnsTargetResourceTargetResource,
            Map<String, dynamic>
          >(targetResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      hostedZoneArn: pulumi.decodeOptionalInput(
        map['hostedZoneArn'],
        pulumi.decodeString,
      ),
      recordSetId: pulumi.decodeOptionalInput(
        map['recordSetId'],
        pulumi.decodeString,
      ),
      recordType: pulumi.decodeOptionalInput(
        map['recordType'],
        pulumi.decodeString,
      ),
      targetResource: pulumi.decodeOptionalObjectInput(
        map['targetResource'],
        ResourceSetResourceDnsTargetResourceTargetResource.fromMap,
      ),
    );
  }
}
