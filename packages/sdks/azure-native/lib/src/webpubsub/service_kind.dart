import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the service
enum ServiceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWebPubSub("WebPubSub"),
  valueSocketIO("SocketIO");

  static ServiceKind fromValue(String value) => switch (value) {
    "WebPubSub" => .valueWebPubSub,
    "SocketIO" => .valueSocketIO,
    _ => throw ArgumentError('Unknown ServiceKind value: $value'),
  };
}
