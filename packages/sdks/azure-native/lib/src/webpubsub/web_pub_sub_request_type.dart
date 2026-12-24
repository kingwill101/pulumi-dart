import 'package:pulumi/pulumi.dart' as pulumi;

/// The incoming request type to the service
enum WebPubSubRequestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClientConnection("ClientConnection"),
  valueServerConnection("ServerConnection"),
  valueRESTAPI("RESTAPI"),
  valueTrace("Trace");

  static WebPubSubRequestType fromValue(String value) => switch (value) {
    "ClientConnection" => .valueClientConnection,
    "ServerConnection" => .valueServerConnection,
    "RESTAPI" => .valueRESTAPI,
    "Trace" => .valueTrace,
    _ => throw ArgumentError('Unknown WebPubSubRequestType value: $value'),
  };
}
