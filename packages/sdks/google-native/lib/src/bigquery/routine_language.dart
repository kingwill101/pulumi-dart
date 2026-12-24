import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Defaults to "SQL" if remote_function_options field is absent, not set otherwise.
enum RoutineLanguage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  languageUnspecified("LANGUAGE_UNSPECIFIED"),
  sql("SQL"),
  javascript("JAVASCRIPT"),
  python("PYTHON"),
  java("JAVA"),
  scala("SCALA");

  static RoutineLanguage fromValue(String value) => switch (value) {
    "LANGUAGE_UNSPECIFIED" => .languageUnspecified,
    "SQL" => .sql,
    "JAVASCRIPT" => .javascript,
    "PYTHON" => .python,
    "JAVA" => .java,
    "SCALA" => .scala,
    _ => throw ArgumentError('Unknown RoutineLanguage value: $value'),
  };
}
