import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for how the initial upload sync session is performed.
enum InitialUploadPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serverAuthoritative("ServerAuthoritative"),
  merge("Merge");

  static InitialUploadPolicy fromValue(String value) => switch (value) {
    "ServerAuthoritative" => .serverAuthoritative,
    "Merge" => .merge,
    _ => throw ArgumentError('Unknown InitialUploadPolicy value: $value'),
  };
}
