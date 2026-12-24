import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ClusterState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bOOTSTRAPPING("BOOTSTRAPPING"),
  rUNNING("RUNNING"),
  sTARTING("STARTING"),
  tERMINATED("TERMINATED"),
  tERMINATEDWITHERRORS("TERMINATED_WITH_ERRORS"),
  tERMINATING("TERMINATING"),
  wAITING("WAITING");

  static ClusterState fromValue(String value) => switch (value) {
    "BOOTSTRAPPING" => .bOOTSTRAPPING,
    "RUNNING" => .rUNNING,
    "STARTING" => .sTARTING,
    "TERMINATED" => .tERMINATED,
    "TERMINATED_WITH_ERRORS" => .tERMINATEDWITHERRORS,
    "TERMINATING" => .tERMINATING,
    "WAITING" => .wAITING,
    _ => throw ArgumentError('Unknown ClusterState value: $value'),
  };
}
