// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_placement_group_get_placement_group_args_doc}
/// Arguments for getPlacementGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_placement_group_get_placement_group_args_doc}
class const GetPlacementGroupArgs({
  /// ID of the placement group.
  final pulumi.Input<int?>? id,

  /// (map) User-defined labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels,

  /// Return most recent placement group if multiple are found.
  final pulumi.Input<bool?>? mostRecent,

  /// Name of the placement group.
  final pulumi.Input<String?>? name,

  /// (string) Type of the Placement Group.
  final pulumi.Input<String?>? type,

  /// [Label selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'type': ?type,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
