// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_get_record_set_get_record_set_args_doc}
/// Arguments for getRecordSet.
/// {@endtemplate}
/// {@macro pulumi_dns_get_record_set_get_record_set_args_doc}
class const GetRecordSetArgs({
  /// The Name of the zone.
  required final pulumi.Input<String> managedZone,

  /// The DNS name for the resource.
  required final pulumi.Input<String> name,

  /// The ID of the project for the Google Cloud.
  final pulumi.Input<String?>? project,

  /// The RRSet type. [See this table for supported types](https://cloud.google.com/dns/docs/records#record_type).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedZone': managedZone,
      'name': name,
      'project': ?project,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
