// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_folder_exclusion_folder_exclusion_args_doc}
/// The set of arguments for FolderExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_folder_exclusion_folder_exclusion_args_doc}
class const FolderExclusionArgs({
  /// A human-readable description.
  final pulumi.Input<String?>? description,

  /// Whether this exclusion rule should be disabled or not. This defaults to
  /// false.
  final pulumi.Input<bool?>? disabled,

  /// The filter to apply when excluding logs. Only log entries that match the filter are excluded.
  /// See [Advanced Log Filters](https://cloud.google.com/logging/docs/view/advanced-filters) for information on how to
  /// write a filter.
  required final pulumi.Input<String> filter,

  /// The folder to be exported to the sink. Note that either [FOLDER_ID] or "folders/[FOLDER_ID]" is
  /// accepted.
  required final pulumi.Input<String> folder,

  /// The name of the logging exclusion.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'disabled': ?disabled,
      'filter': filter,
      'folder': folder,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
