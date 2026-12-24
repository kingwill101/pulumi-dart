import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy.
enum Policy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  synchronizeBeginExtension("SynchronizeBeginExtension");

  static Policy fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "SynchronizeBeginExtension" => .synchronizeBeginExtension,
    _ => throw ArgumentError('Unknown Policy value: $value'),
  };
}
