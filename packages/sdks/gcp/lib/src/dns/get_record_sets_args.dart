// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_get_record_sets_get_record_sets_args_doc}
/// Arguments for getRecordSets.
/// {@endtemplate}
/// {@macro pulumi_dns_get_record_sets_get_record_sets_args_doc}
class const GetRecordSetsArgs({
  /// The name of the managed zone to fetch the record sets from.
  required final pulumi.Input<String> managedZone,

  /// The name of the record set to filter by.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of the record set to filter by.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedZone': managedZone,
      'name': ?name,
      'project': ?project,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
