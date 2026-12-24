// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_permission.dart';

/// {@template pulumi_quicksight_folder_folder_args_doc}
/// The set of arguments for Folder.
/// {@endtemplate}
/// {@macro pulumi_quicksight_folder_folder_args_doc}
class const FolderArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Identifier for the folder.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> folderId,

  /// Type of folder. By default, it is `SHARED`. Valid values are: `SHARED`.
  final pulumi.Input<String?>? folderType,

  /// Display name for the folder.
  final pulumi.Input<String?>? name,

  /// ARN for the parent folder. If not set, creates a root-level folder.
  final pulumi.Input<String?>? parentFolderArn,

  /// Set of resource permissions on the folder. Maximum of 64 items. See `permissions` Block.
  final pulumi.Input<List<FolderPermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'folderId': folderId,
      'folderType': ?folderType,
      'name': ?name,
      'parentFolderArn': ?parentFolderArn,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FolderPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<FolderPermission, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      folderType: pulumi.decodeOptionalInput(
        map['folderType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentFolderArn: pulumi.decodeOptionalInput(
        map['parentFolderArn'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, FolderPermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
