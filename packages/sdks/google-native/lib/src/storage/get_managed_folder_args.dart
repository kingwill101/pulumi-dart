// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_managed_folder_args_doc}
/// Arguments for getManagedFolder.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_managed_folder_args_doc}
class const GetManagedFolderArgs({
  required final pulumi.Input<String> bucket,
  final pulumi.Input<String?>? ifMetagenerationMatch,
  final pulumi.Input<String?>? ifMetagenerationNotMatch,
  required final pulumi.Input<String> managedFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'ifMetagenerationMatch': ?ifMetagenerationMatch,
      'ifMetagenerationNotMatch': ?ifMetagenerationNotMatch,
      'managedFolder': managedFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      ifMetagenerationMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationNotMatch'],
        pulumi.decodeString,
      ),
      managedFolder: pulumi.decodeInput(
        map['managedFolder'],
        pulumi.decodeString,
      ),
    );
  }
}
