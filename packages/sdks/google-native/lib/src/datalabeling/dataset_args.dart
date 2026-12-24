// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_dataset_args_doc}
/// The set of arguments for Dataset.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_dataset_args_doc}
class const DatasetArgs({
  /// Optional. User-provided description of the annotation specification set. The description can be up to 10000 characters long.
  final pulumi.Input<String?>? description,

  /// The display name of the dataset. Maximum of 64 characters.
  required final pulumi.Input<String> displayName,

  /// Last time that the Dataset is migrated to AI Platform V2. If any of the AnnotatedDataset is migrated, the last_migration_time in Dataset is also updated.
  final pulumi.Input<String?>? lastMigrateTime,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'lastMigrateTime': ?lastMigrateTime,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      lastMigrateTime: pulumi.decodeOptionalInput(
        map['lastMigrateTime'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
