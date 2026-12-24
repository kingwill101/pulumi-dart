// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alloydb_get_supported_database_flags_get_supported_database_flags_args_doc}
/// Arguments for getSupportedDatabaseFlags.
/// {@endtemplate}
/// {@macro pulumi_alloydb_get_supported_database_flags_get_supported_database_flags_args_doc}
class const GetSupportedDatabaseFlagsArgs({
  /// The canonical id of the location. For example: `us-east1`.
  required final pulumi.Input<String> location,

  /// The ID of the project.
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
