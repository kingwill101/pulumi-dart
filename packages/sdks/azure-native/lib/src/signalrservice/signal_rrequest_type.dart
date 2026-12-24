import 'package:pulumi/pulumi.dart' as pulumi;

/// The incoming request type to the service
enum SignalRRequestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClientConnection("ClientConnection"),
  valueServerConnection("ServerConnection"),
  valueRESTAPI("RESTAPI"),
  valueTrace("Trace");

  static SignalRRequestType fromValue(String value) => switch (value) {
    "ClientConnection" => .valueClientConnection,
    "ServerConnection" => .valueServerConnection,
    "RESTAPI" => .valueRESTAPI,
    "Trace" => .valueTrace,
    _ => throw ArgumentError('Unknown SignalRRequestType value: $value'),
  };
}
