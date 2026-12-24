import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation to be performed on the object.
enum StorageTaskOperationName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  setBlobTier("SetBlobTier"),
  setBlobTags("SetBlobTags"),
  setBlobImmutabilityPolicy("SetBlobImmutabilityPolicy"),
  setBlobLegalHold("SetBlobLegalHold"),
  setBlobExpiry("SetBlobExpiry"),
  deleteBlob("DeleteBlob"),
  undeleteBlob("UndeleteBlob");

  static StorageTaskOperationName fromValue(String value) => switch (value) {
    "SetBlobTier" => .setBlobTier,
    "SetBlobTags" => .setBlobTags,
    "SetBlobImmutabilityPolicy" => .setBlobImmutabilityPolicy,
    "SetBlobLegalHold" => .setBlobLegalHold,
    "SetBlobExpiry" => .setBlobExpiry,
    "DeleteBlob" => .deleteBlob,
    "UndeleteBlob" => .undeleteBlob,
    _ => throw ArgumentError('Unknown StorageTaskOperationName value: $value'),
  };
}
