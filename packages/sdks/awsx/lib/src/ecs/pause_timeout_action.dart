import 'package:pulumi/pulumi.dart' as pulumi;

enum PauseTimeoutAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rOLLBACK("ROLLBACK"),
  cONTINUE("CONTINUE");

  static PauseTimeoutAction fromValue(String value) => switch (value) {
    "ROLLBACK" => .rOLLBACK,
    "CONTINUE" => .cONTINUE,
    _ => throw ArgumentError('Unknown PauseTimeoutAction value: $value'),
  };
}
