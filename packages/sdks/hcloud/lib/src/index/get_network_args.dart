// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_network_get_network_args_doc}
/// Arguments for getNetwork.
/// {@endtemplate}
/// {@macro pulumi_index_get_network_get_network_args_doc}
class const GetNetworkArgs({
  /// ID of the Network.
  final pulumi.Input<int?>? id,

  /// IPv4 prefix of the Network.
  final pulumi.Input<String?>? ipRange,
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<bool?>? mostRecent,

  /// Name of the Network.
  final pulumi.Input<String?>? name,

  /// Label Selector. For more information about possible values, visit the [Hetzner Cloud Documentation](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipRange': ?ipRange,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      ipRange: pulumi.decodeOptionalInput(map['ipRange'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
