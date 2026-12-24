// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_region_from_zone_region_from_zone_args_doc}
/// Arguments for regionFromZone.
/// {@endtemplate}
/// {@macro pulumi_index_region_from_zone_region_from_zone_args_doc}
class const RegionFromZoneArgs({
  /// A string of a resource's zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zone: pulumi.decodeInput(map['zone'], pulumi.decodeString));
  }
}
