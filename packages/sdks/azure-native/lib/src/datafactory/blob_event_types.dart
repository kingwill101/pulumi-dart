import 'package:pulumi/pulumi.dart' as pulumi;

enum BlobEventTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftStorageBlobCreated("Microsoft.Storage.BlobCreated"),
  microsoftStorageBlobDeleted("Microsoft.Storage.BlobDeleted");

  static BlobEventTypes fromValue(String value) => switch (value) {
    "Microsoft.Storage.BlobCreated" => .microsoftStorageBlobCreated,
    "Microsoft.Storage.BlobDeleted" => .microsoftStorageBlobDeleted,
    _ => throw ArgumentError('Unknown BlobEventTypes value: $value'),
  };
}
