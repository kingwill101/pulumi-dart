import 'package:pulumi/pulumi.dart' as pulumi;

/// The monitoring status of the endpoint.
enum EndpointMonitorStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  checkingEndpoint("CheckingEndpoint"),
  online("Online"),
  degraded("Degraded"),
  disabled("Disabled"),
  inactive("Inactive"),
  stopped("Stopped"),
  unmonitored("Unmonitored");

  static EndpointMonitorStatus fromValue(String value) => switch (value) {
    "CheckingEndpoint" => .checkingEndpoint,
    "Online" => .online,
    "Degraded" => .degraded,
    "Disabled" => .disabled,
    "Inactive" => .inactive,
    "Stopped" => .stopped,
    "Unmonitored" => .unmonitored,
    _ => throw ArgumentError('Unknown EndpointMonitorStatus value: $value'),
  };
}
