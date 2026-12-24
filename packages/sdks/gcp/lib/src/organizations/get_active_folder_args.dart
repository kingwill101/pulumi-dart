// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_active_folder_get_active_folder_args_doc}
/// Arguments for getActiveFolder.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_active_folder_get_active_folder_args_doc}
class const GetActiveFolderArgs({
  /// The API method to use to search for the folder. Valid values are `LIST` and `SEARCH`. Default Value is `LIST`. `LIST` is [strongly consistent](https://docs.cloud.google.com/resource-manager/reference/rest/v3/folders/list#:~:text=list()%20provides%20a-,strongly%20consistent,-view%20of%20the) and requires `resourcemanager.folders.list` on the parent folder, while `SEARCH` is [eventually consistent](https://docs.cloud.google.com/resource-manager/reference/rest/v3/folders/search#:~:text=eventually%20consistent) and only returns folders that the user has `resourcemanager.folders.get` permission on.
  final pulumi.Input<String?>? apiMethod,

  /// The folder's display name.
  required final pulumi.Input<String> displayName,

  /// The resource name of the parent Folder or Organization.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiMethod': ?apiMethod,
      'displayName': displayName,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiMethod: pulumi.decodeOptionalInput(
        map['apiMethod'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
