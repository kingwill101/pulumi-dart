// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_folder_get_folder_args_doc}
/// Arguments for getFolder.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_folder_get_folder_args_doc}
class const GetFolderArgs({
  /// The name of the Folder in the form `{folder_id}` or `folders/{folder_id}`.
  required final pulumi.Input<String> folder,

  /// `true` to find the organization that the folder belongs, `false` to avoid the lookup. It searches up the tree. (defaults to `false`)
  final pulumi.Input<bool?>? lookupOrganization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folder': folder,
      'lookupOrganization': ?lookupOrganization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      lookupOrganization: pulumi.decodeOptionalInput(
        map['lookupOrganization'],
        pulumi.decodeBool,
      ),
    );
  }
}
