import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the service
enum ServiceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSignalR("SignalR"),
  valueRawWebSockets("RawWebSockets");

  static ServiceKind fromValue(String value) => switch (value) {
    "SignalR" => .valueSignalR,
    "RawWebSockets" => .valueRawWebSockets,
    _ => throw ArgumentError('Unknown ServiceKind value: $value'),
  };
}
