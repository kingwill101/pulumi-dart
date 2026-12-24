import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of blob storage event type to process.
enum BlobStorageEventType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftStorageBlobCreated("Microsoft.Storage.BlobCreated"),
  valueMicrosoftStorageBlobRenamed("Microsoft.Storage.BlobRenamed");

  static BlobStorageEventType fromValue(String value) => switch (value) {
    "Microsoft.Storage.BlobCreated" => .valueMicrosoftStorageBlobCreated,
    "Microsoft.Storage.BlobRenamed" => .valueMicrosoftStorageBlobRenamed,
    _ => throw ArgumentError('Unknown BlobStorageEventType value: $value'),
  };
}
