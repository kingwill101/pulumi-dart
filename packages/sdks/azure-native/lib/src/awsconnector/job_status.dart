import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum JobStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cANCELLED("CANCELLED"),
  cOMPLETE("COMPLETE"),
  iDLE("IDLE"),
  pAUSED("PAUSED"),
  rUNNING("RUNNING"),
  uSERPAUSED("USER_PAUSED");

  static JobStatus fromValue(String value) => switch (value) {
    "CANCELLED" => .cANCELLED,
    "COMPLETE" => .cOMPLETE,
    "IDLE" => .iDLE,
    "PAUSED" => .pAUSED,
    "RUNNING" => .rUNNING,
    "USER_PAUSED" => .uSERPAUSED,
    _ => throw ArgumentError('Unknown JobStatus value: $value'),
  };
}
