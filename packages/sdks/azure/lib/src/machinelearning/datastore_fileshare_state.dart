// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatastoreFileshare resources.
class const DatastoreFileshareState({
  /// The access key of the Storage Account. Conflicts with `sharedAccessSignature`.
  final pulumi.Input<String?>? accountKey,

  /// Text used to describe the asset. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? description,

  /// Indicate whether this Machines Learning DataStore is the default for the Workspace.
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? name,

  /// Specifies which identity to use when retrieving data from the specified source. Defaults to `None`. Possible values are `None`, `WorkspaceSystemAssignedIdentity` and `WorkspaceUserAssignedIdentity`.
  final pulumi.Input<String?>? serviceDataIdentity,

  /// The Shared Access Signature of the Storage Account. Conflicts with `accountKey`.
  final pulumi.Input<String?>? sharedAccessSignature,

  /// The ID of the Storage Account File Share. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? storageFileshareId,

  /// A mapping of tags which should be assigned to the Machine Learning DataStore. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Machine Learning Workspace. Changing this forces a new Machine Learning DataStore to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'description': ?description,
      'isDefault': ?isDefault,
      'name': ?name,
      'serviceDataIdentity': ?serviceDataIdentity,
      'sharedAccessSignature': ?sharedAccessSignature,
      'storageFileshareId': ?storageFileshareId,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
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
      serviceDataIdentity: pulumi.decodeOptionalInput(
        map['serviceDataIdentity'],
        pulumi.decodeString,
      ),
      sharedAccessSignature: pulumi.decodeOptionalInput(
        map['sharedAccessSignature'],
        pulumi.decodeString,
      ),
      storageFileshareId: pulumi.decodeOptionalInput(
        map['storageFileshareId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
