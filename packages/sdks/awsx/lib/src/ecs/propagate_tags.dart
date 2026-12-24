import 'package:pulumi/pulumi.dart' as pulumi;

enum PropagateTags(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sERVICE("SERVICE"),
  tASKDEFINITION("TASK_DEFINITION");

  static PropagateTags fromValue(String value) => switch (value) {
    "SERVICE" => .sERVICE,
    "TASK_DEFINITION" => .tASKDEFINITION,
    _ => throw ArgumentError('Unknown PropagateTags value: $value'),
  };
}
