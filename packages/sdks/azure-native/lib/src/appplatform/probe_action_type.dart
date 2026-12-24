import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the action to take to perform the health check.
enum ProbeActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHTTPGetAction("HTTPGetAction"),
  valueTCPSocketAction("TCPSocketAction"),
  valueExecAction("ExecAction");

  static ProbeActionType fromValue(String value) => switch (value) {
    "HTTPGetAction" => .valueHTTPGetAction,
    "TCPSocketAction" => .valueTCPSocketAction,
    "ExecAction" => .valueExecAction,
    _ => throw ArgumentError('Unknown ProbeActionType value: $value'),
  };
}
