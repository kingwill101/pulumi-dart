// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_configuration_resource_configuration_definition.dart';
import 'resource_configuration_timeouts.dart';

/// Input properties used for looking up and filtering ResourceConfiguration resources.
class const ResourceConfigurationState({
  /// Allow or Deny the association of this resource to a shareable service network.
  final pulumi.Input<bool?>? allowAssociationToShareableServiceNetwork,

  /// ARN of the resource gateway.
  final pulumi.Input<String?>? arn,

  /// Custom domain name for your resource configuration. Additionally, provide a `domainVerificationId` to prove your ownership of a domain.
  final pulumi.Input<String?>? customDomainName,

  /// ARN of the domain verification.
  final pulumi.Input<String?>? domainVerificationArn,

  /// Domain verification ID of your verified custom domain name. If you don't provide an ID, you must configure the DNS settings yourself.
  final pulumi.Input<String?>? domainVerificationId,

  /// Domain verification status.
  final pulumi.Input<String?>? domainVerificationStatus,

  /// Name for the Resource Configuration.
  final pulumi.Input<String?>? name,

  /// Port ranges to access the Resource either single port `80` or range `80-81` range. For `CIDR` resource configurations, include port `53` to allow DNS.
  final pulumi.Input<List<String>?>? portRanges,

  /// Protocol for the Resource. Valid values are `TCP` and `TCP_UDP`. `TCP_UDP` is only supported when `type` is `CIDR` (UDP is only supported for DNS). MUST be specified if `resourceConfigurationGroupId` is not.
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details of the Resource Configuration. See `resourceConfigurationDefinition` Block for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ResourceConfigurationResourceConfigurationDefinition?>?
  resourceConfigurationDefinition,

  /// ID of Resource Configuration where `type` is `CHILD`.
  final pulumi.Input<String?>? resourceConfigurationGroupId,

  /// ID of the Resource Gateway used to access the resource. MUST be specified if `resourceConfigurationGroupId` is not.
  final pulumi.Input<String?>? resourceGatewayIdentifier,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ResourceConfigurationTimeouts?>? timeouts,

  /// Type of Resource Configuration. Must be one of `GROUP`, `CHILD`, `SINGLE`, `ARN`, `CIDR`. Use `CIDR` with a `cidrResource` block.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAssociationToShareableServiceNetwork':
          ?allowAssociationToShareableServiceNetwork,
      'arn': ?arn,
      'customDomainName': ?customDomainName,
      'domainVerificationArn': ?domainVerificationArn,
      'domainVerificationId': ?domainVerificationId,
      'domainVerificationStatus': ?domainVerificationStatus,
      'name': ?name,
      'portRanges': ?portRanges,
      'protocol': ?protocol,
      'region': ?region,
      'resourceConfigurationDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceConfigurationResourceConfigurationDefinition,
            Map<String, dynamic>
          >(resourceConfigurationDefinition, (value) => value.toMap()),
      'resourceConfigurationGroupId': ?resourceConfigurationGroupId,
      'resourceGatewayIdentifier': ?resourceGatewayIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAssociationToShareableServiceNetwork: pulumi.decodeOptionalInput(
        map['allowAssociationToShareableServiceNetwork'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      customDomainName: pulumi.decodeOptionalInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      domainVerificationArn: pulumi.decodeOptionalInput(
        map['domainVerificationArn'],
        pulumi.decodeString,
      ),
      domainVerificationId: pulumi.decodeOptionalInput(
        map['domainVerificationId'],
        pulumi.decodeString,
      ),
      domainVerificationStatus: pulumi.decodeOptionalInput(
        map['domainVerificationStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceConfigurationDefinition: pulumi.decodeOptionalObjectInput(
        map['resourceConfigurationDefinition'],
        ResourceConfigurationResourceConfigurationDefinition.fromMap,
      ),
      resourceConfigurationGroupId: pulumi.decodeOptionalInput(
        map['resourceConfigurationGroupId'],
        pulumi.decodeString,
      ),
      resourceGatewayIdentifier: pulumi.decodeOptionalInput(
        map['resourceGatewayIdentifier'],
        pulumi.decodeString,
      ),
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
        ResourceConfigurationTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
