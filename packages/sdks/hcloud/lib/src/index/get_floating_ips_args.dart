// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_floating_ips_get_floating_ips_args_doc}
/// Arguments for getFloatingIps.
/// {@endtemplate}
/// {@macro pulumi_index_get_floating_ips_get_floating_ips_args_doc}
class const GetFloatingIpsArgs({
  /// The ID of this resource.
  final pulumi.Input<String?>? id,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'withSelector': ?withSelector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
