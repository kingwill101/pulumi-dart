// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_data_source_references_get_data_source_references_args_doc}
/// Arguments for getDataSourceReferences.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_data_source_references_get_data_source_references_args_doc}
class const GetDataSourceReferencesArgs({
  required final pulumi.Input<String> location,

  /// - (Optional) The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
