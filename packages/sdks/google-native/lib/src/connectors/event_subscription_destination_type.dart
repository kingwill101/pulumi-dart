import 'package:pulumi/pulumi.dart' as pulumi;

/// type of the destination
enum EventSubscriptionDestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  endpoint("ENDPOINT");

  static EventSubscriptionDestinationType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "ENDPOINT" => .endpoint,
        _ => throw ArgumentError(
          'Unknown EventSubscriptionDestinationType value: $value',
        ),
      };
}
