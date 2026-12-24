// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FolderSettings resources.
class const FolderSettingsState({
  /// The default storage location for new resources, e.g. buckets. Only valid for global location.
  final pulumi.Input<String?>? defaultStorageLocation,

  /// The folder ID.
  final pulumi.Input<String?>? folder,

  /// The default Cloud KMS key to use for new resources. Only valid for regional locations.
  final pulumi.Input<String?>? kmsKeyName,

  /// The location of the settings.
  final pulumi.Input<String?>? location,

  /// The resource name of the settings.
  final pulumi.Input<String?>? name,

  /// The service account used by Cloud Observability for this folder.
  final pulumi.Input<String?>? serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocation': ?defaultStorageLocation,
      'folder': ?folder,
      'kmsKeyName': ?kmsKeyName,
      'location': ?location,
      'name': ?name,
      'serviceAccountId': ?serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocation: pulumi.decodeOptionalInput(
        map['defaultStorageLocation'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
