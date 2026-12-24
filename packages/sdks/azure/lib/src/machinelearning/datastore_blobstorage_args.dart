// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearning_datastore_blobstorage_datastore_blobstorage_args_doc}
/// The set of arguments for DatastoreBlobstorage.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_datastore_blobstorage_datastore_blobstorage_args_doc}
class const DatastoreBlobstorageArgs({
  /// The access key of the Storage Account. Conflicts with `sharedAccessSignature`.
  final pulumi.Input<String?>? accountKey,

  /// Text used to describe the asset. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? description,

  /// Specifies whether this Machines Learning DataStore is the default for the Workspace. Defaults to `false`.
  ///
  /// &gt; **Note:** `isDefault` can only be set to `true` on update.
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? name,

  /// Specifies which identity to use when retrieving data from the specified source. Defaults to `None`. Possible values are `None`, `WorkspaceSystemAssignedIdentity` and `WorkspaceUserAssignedIdentity`.
  final pulumi.Input<String?>? serviceDataAuthIdentity,

  /// The Shared Access Signature of the Storage Account. Conflicts with `accountKey`.
  ///
  /// &gt; **Note:** If `serviceDataAuthIdentity` is set to `None` or omitted, one of `accountKey` or `sharedAccessSignature` must be specified.
  final pulumi.Input<String?>? sharedAccessSignature,

  /// The ID of the Storage Account Container. Changing this forces a new Machine Learning DataStore to be created.
  required final pulumi.Input<String> storageContainerId,

  /// A mapping of tags which should be assigned to the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Machine Learning Workspace. Changing this forces a new Machine Learning DataStore to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'description': ?description,
      'isDefault': ?isDefault,
      'name': ?name,
      'serviceDataAuthIdentity': ?serviceDataAuthIdentity,
      'sharedAccessSignature': ?sharedAccessSignature,
      'storageContainerId': storageContainerId,
      'tags': ?tags,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceDataAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAuthIdentity'],
        pulumi.decodeString,
      ),
      sharedAccessSignature: pulumi.decodeOptionalInput(
        map['sharedAccessSignature'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
