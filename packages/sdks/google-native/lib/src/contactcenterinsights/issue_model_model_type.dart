import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the model.
enum IssueModelModelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modelTypeUnspecified("MODEL_TYPE_UNSPECIFIED"),
  typeV1("TYPE_V1"),
  typeV2("TYPE_V2");

  static IssueModelModelType fromValue(String value) => switch (value) {
    "MODEL_TYPE_UNSPECIFIED" => .modelTypeUnspecified,
    "TYPE_V1" => .typeV1,
    "TYPE_V2" => .typeV2,
    _ => throw ArgumentError('Unknown IssueModelModelType value: $value'),
  };
}
