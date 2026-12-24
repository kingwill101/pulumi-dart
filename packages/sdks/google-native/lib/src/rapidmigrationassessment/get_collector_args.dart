// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rapidmigrationassessment_v1_get_collector_args_doc}
/// Arguments for getCollector.
/// {@endtemplate}
/// {@macro pulumi_rapidmigrationassessment_v1_get_collector_args_doc}
class const GetCollectorArgs({
  required final pulumi.Input<String> collectorId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorId': collectorId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorId: pulumi.decodeInput(map['collectorId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
