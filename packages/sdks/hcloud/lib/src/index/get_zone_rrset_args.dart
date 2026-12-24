// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zone_rrset_get_zone_rrset_args_doc}
/// Arguments for getZoneRrset.
/// {@endtemplate}
/// {@macro pulumi_index_get_zone_rrset_get_zone_rrset_args_doc}
class const GetZoneRrsetArgs({
  /// ID of the Zone RRSet.
  final pulumi.Input<String?>? id,

  /// Name of the Zone RRSet.
  final pulumi.Input<String?>? name,

  /// Type of the Zone RRSet.
  final pulumi.Input<String?>? type,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final pulumi.Input<String?>? withSelector,

  /// ID or Name of the parent Zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'type': ?type,
      'withSelector': ?withSelector,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
