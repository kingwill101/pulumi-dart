import 'package:pulumi/pulumi.dart' as pulumi;

enum TargetActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  update("update");

  static TargetActionType fromValue(String value) => switch (value) {
    "update" => .update,
    _ => throw ArgumentError('Unknown TargetActionType value: $value'),
  };
}
