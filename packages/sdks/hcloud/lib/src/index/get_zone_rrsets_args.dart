// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zone_rrsets_get_zone_rrsets_args_doc}
/// Arguments for getZoneRrsets.
/// {@endtemplate}
/// {@macro pulumi_index_get_zone_rrsets_get_zone_rrsets_args_doc}
class const GetZoneRrsetsArgs({
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,

  /// ID or Name of the parent Zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'withSelector': ?withSelector, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
