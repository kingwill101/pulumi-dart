// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_folder_exclusion_args_doc}
/// Arguments for getFolderExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_folder_exclusion_args_doc}
class const GetFolderExclusionArgs({
  required final pulumi.Input<String> exclusionId,
  required final pulumi.Input<String> folderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exclusionId': exclusionId, 'folderId': folderId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionId: pulumi.decodeInput(map['exclusionId'], pulumi.decodeString),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
    );
  }
}
