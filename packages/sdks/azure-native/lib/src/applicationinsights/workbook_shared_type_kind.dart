import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of workbook. Only valid value is shared.
enum WorkbookSharedTypeKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shared("shared");

  static WorkbookSharedTypeKind fromValue(String value) => switch (value) {
    "shared" => .shared,
    _ => throw ArgumentError('Unknown WorkbookSharedTypeKind value: $value'),
  };
}
