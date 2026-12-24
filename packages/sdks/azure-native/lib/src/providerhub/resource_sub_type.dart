import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource sub type.
enum ResourceSubType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  asyncOperation("AsyncOperation");

  static ResourceSubType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "AsyncOperation" => .asyncOperation,
    _ => throw ArgumentError('Unknown ResourceSubType value: $value'),
  };
}
