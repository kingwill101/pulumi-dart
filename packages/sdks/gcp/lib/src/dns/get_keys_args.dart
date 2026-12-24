// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_get_keys_get_keys_args_doc}
/// Arguments for getKeys.
/// {@endtemplate}
/// {@macro pulumi_dns_get_keys_get_keys_args_doc}
class const GetKeysArgs({
  /// The name or id of the Cloud DNS managed zone.
  required final pulumi.Input<String> managedZone,

  /// The ID of the project in which the resource belongs. If `project` is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedZone': managedZone, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
