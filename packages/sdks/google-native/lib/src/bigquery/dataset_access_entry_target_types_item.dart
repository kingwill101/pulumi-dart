import 'package:pulumi/pulumi.dart' as pulumi;

enum DatasetAccessEntryTargetTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  targetTypeUnspecified("TARGET_TYPE_UNSPECIFIED"),
  views("VIEWS"),
  routines("ROUTINES");

  static DatasetAccessEntryTargetTypesItem fromValue(String value) =>
      switch (value) {
        "TARGET_TYPE_UNSPECIFIED" => .targetTypeUnspecified,
        "VIEWS" => .views,
        "ROUTINES" => .routines,
        _ => throw ArgumentError(
          'Unknown DatasetAccessEntryTargetTypesItem value: $value',
        ),
      };
}
