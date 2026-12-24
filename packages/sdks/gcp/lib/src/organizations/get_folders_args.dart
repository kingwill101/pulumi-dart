// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_folders_get_folders_args_doc}
/// Arguments for getFolders.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_folders_get_folders_args_doc}
class const GetFoldersArgs({
  /// A string parent as defined in the [REST API](https://docs.cloud.google.com/resource-manager/reference/rest/v3/folders/list#query-parameters).
  required final pulumi.Input<String> parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parentId': parentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
    );
  }
}
