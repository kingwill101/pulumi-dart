// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zones_get_zones_args_doc}
/// Arguments for getZones.
/// {@endtemplate}
/// {@macro pulumi_index_get_zones_get_zones_args_doc}
class const GetZonesArgs({
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'withSelector': ?withSelector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
