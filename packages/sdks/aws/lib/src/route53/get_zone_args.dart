// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_zone_get_zone_args_doc}
/// Arguments for getZone.
/// {@endtemplate}
/// {@macro pulumi_route53_get_zone_get_zone_args_doc}
class const GetZoneArgs({
  /// Boolean to indicate whether to enable accelerated recovery for the hosted zone.
  final pulumi.Input<bool?>? enableAcceleratedRecovery,

  /// Hosted Zone name of the desired Hosted Zone. If blank, then accept any name, filtering on only `privateZone`, `vpcId` and `tags`.
  final pulumi.Input<String?>? name,

  /// Filter to only private Hosted Zones.
  final pulumi.Input<bool?>? privateZone,

  /// A map of tags, each pair of which must exactly match a pair on the desired Hosted Zone.
  ///
  /// The arguments of this data source act as filters for querying the available Hosted Zone.
  ///
  /// - The given filter must match exactly one Hosted Zone.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Filter to private Hosted Zones associated with the specified `vpcId`.
  final pulumi.Input<String?>? vpcId,

  /// and `name` are mutually exclusive.
  /// - If you use the `name` argument for a private Hosted Zone, you need to set the `privateZone` argument to `true`.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAcceleratedRecovery': ?enableAcceleratedRecovery,
      'name': ?name,
      'privateZone': ?privateZone,
      'tags': ?tags,
      'vpcId': ?vpcId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAcceleratedRecovery: pulumi.decodeOptionalInput(
        map['enableAcceleratedRecovery'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateZone: pulumi.decodeOptionalInput(
        map['privateZone'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
