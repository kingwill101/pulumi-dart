import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the transport type.
enum ServiceBusTransportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNetMessaging("NetMessaging"),
  valueAMQP("AMQP");

  static ServiceBusTransportType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "NetMessaging" => .valueNetMessaging,
    "AMQP" => .valueAMQP,
    _ => throw ArgumentError('Unknown ServiceBusTransportType value: $value'),
  };
}
