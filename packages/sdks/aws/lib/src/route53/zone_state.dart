// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_vpc.dart';

/// Input properties used for looking up and filtering Zone resources.
class ZoneState {
  /// ARN of the Hosted Zone.
  final pulumi.Input<String?>? arn;

  /// A comment for the hosted zone. Defaults to 'Managed by Pulumi'.
  final pulumi.Input<String?>? comment;

  /// The ID of the reusable delegation set whose NS records you want to assign to the hosted zone. Conflicts with `vpc` as delegation sets can only be used for public zones.
  final pulumi.Input<String?>? delegationSetId;

  /// Boolean to indicate whether to enable accelerated recovery for the hosted zone. Defaults to `false`. Once set, switching to `false` requires explicitly specifying `false` rather than removing the argument.
  final pulumi.Input<bool?>? enableAcceleratedRecovery;

  /// Whether to destroy all records (possibly managed outside of this provider) in the zone when destroying the zone.
  final pulumi.Input<bool?>? forceDestroy;

  /// This is the name of the hosted zone.
  final pulumi.Input<String?>? name;

  /// A list of name servers in associated (or default) delegation set.
  /// Find more about delegation sets in [AWS docs](https://docs.aws.amazon.com/Route53/latest/APIReference/actions-on-reusable-delegation-sets.html).
  final pulumi.Input<List<String>?>? nameServers;

  /// The Route 53 name server that created the SOA record.
  final pulumi.Input<String?>? primaryNameServer;

  /// A mapping of tags to assign to the zone. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Configuration block(s) specifying VPC(s) to associate with a private hosted zone. Conflicts with the `delegationSetId` argument in this resource and any `aws.route53.ZoneAssociation` resource specifying the same zone ID. Detailed below.
  final pulumi.Input<List<ZoneVpc>?>? vpcs;

  /// The Hosted Zone ID. This can be referenced by zone records.
  final pulumi.Input<String?>? zoneId;

  /// Creates a new [ZoneState].
  /// [arn] ARN of the Hosted Zone.
  /// [comment] A comment for the hosted zone. Defaults to 'Managed by Pulumi'.
  /// [delegationSetId] The ID of the reusable delegation set whose NS records you want to assign to the hosted zone. Conflicts with `vpc` as delegation sets can only be used for public zones.
  /// [enableAcceleratedRecovery] Boolean to indicate whether to enable accelerated recovery for the hosted zone. Defaults to `false`. Once set, switching to `false` requires explicitly specifying `false` rather than removing the argument.
  /// [forceDestroy] Whether to destroy all records (possibly managed outside of this provider) in the zone when destroying the zone.
  /// [name] This is the name of the hosted zone.
  /// [nameServers] A list of name servers in associated (or default) delegation set.
  /// [primaryNameServer] The Route 53 name server that created the SOA record.
  /// [tags] A mapping of tags to assign to the zone. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [vpcs] Configuration block(s) specifying VPC(s) to associate with a private hosted zone. Conflicts with the `delegationSetId` argument in this resource and any `aws.route53.ZoneAssociation` resource specifying the same zone ID. Detailed below.
  /// [zoneId] The Hosted Zone ID. This can be referenced by zone records.
  new({
    this.arn,
    pulumi.Input<String?>? comment,
    this.delegationSetId,
    this.enableAcceleratedRecovery,
    this.forceDestroy,
    this.name,
    this.nameServers,
    this.primaryNameServer,
    this.tags,
    this.tagsAll,
    this.vpcs,
    this.zoneId,
  }) : comment = comment ?? pulumi.Input.fromValue('Managed by Pulumi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'delegationSetId': ?delegationSetId,
      'enableAcceleratedRecovery': ?enableAcceleratedRecovery,
      'forceDestroy': ?forceDestroy,
      'name': ?name,
      'nameServers': ?nameServers,
      'primaryNameServer': ?primaryNameServer,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZoneVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) => pulumi.Input.encodeList<ZoneVpc, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      delegationSetId: pulumi.decodeOptionalInput(
        map['delegationSetId'],
        pulumi.decodeString,
      ),
      enableAcceleratedRecovery: pulumi.decodeOptionalInput(
        map['enableAcceleratedRecovery'],
        pulumi.decodeBool,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primaryNameServer: pulumi.decodeOptionalInput(
        map['primaryNameServer'],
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
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(value, ZoneVpc.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
