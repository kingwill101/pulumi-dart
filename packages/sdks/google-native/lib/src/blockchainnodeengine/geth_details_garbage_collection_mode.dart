import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. Blockchain garbage collection mode.
enum GethDetailsGarbageCollectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  garbageCollectionModeUnspecified("GARBAGE_COLLECTION_MODE_UNSPECIFIED"),
  full("FULL"),
  archive("ARCHIVE");

  static GethDetailsGarbageCollectionMode fromValue(String value) =>
      switch (value) {
        "GARBAGE_COLLECTION_MODE_UNSPECIFIED" =>
          .garbageCollectionModeUnspecified,
        "FULL" => .full,
        "ARCHIVE" => .archive,
        _ => throw ArgumentError(
          'Unknown GethDetailsGarbageCollectionMode value: $value',
        ),
      };
}
