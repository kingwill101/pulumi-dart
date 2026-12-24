// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_permission.dart';

/// Input properties used for looking up and filtering Folder resources.
class const FolderState({
  /// ARN of the folder.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Time that the folder was created.
  final pulumi.Input<String?>? createdTime,

  /// Identifier for the folder.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? folderId,

  /// Array of ancestor ARN strings for the folder. Empty for root-level folders.
  final pulumi.Input<List<String>?>? folderPaths,

  /// Type of folder. By default, it is `SHARED`. Valid values are: `SHARED`.
  final pulumi.Input<String?>? folderType,

  /// Time that the folder was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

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

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'createdTime': ?createdTime,
      'folderId': ?folderId,
      'folderPaths': ?folderPaths,
      'folderType': ?folderType,
      'lastUpdatedTime': ?lastUpdatedTime,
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
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeOptionalInput(
        map['folderId'],
        pulumi.decodeString,
      ),
      folderPaths: pulumi.decodeOptionalInput(
        map['folderPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      folderType: pulumi.decodeOptionalInput(
        map['folderType'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
