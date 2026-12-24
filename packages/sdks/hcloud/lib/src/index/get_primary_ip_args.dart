// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_primary_ip_get_primary_ip_args_doc}
/// Arguments for getPrimaryIp.
/// {@endtemplate}
/// {@macro pulumi_index_get_primary_ip_get_primary_ip_args_doc}
class const GetPrimaryIpArgs({
  /// ID of the Primary IP.
  final pulumi.Input<int?>? id,

  /// IP address of the Primary IP.
  final pulumi.Input<String?>? ipAddress,

  /// Name of the Primary IP.
  final pulumi.Input<String?>? name,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipAddress': ?ipAddress,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
