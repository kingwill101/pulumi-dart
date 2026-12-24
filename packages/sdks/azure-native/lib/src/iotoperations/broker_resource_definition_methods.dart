import 'package:pulumi/pulumi.dart' as pulumi;

/// Give access for a Broker method (i.e., Connect, Subscribe, or Publish).
enum BrokerResourceDefinitionMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connect("Connect"),
  publish("Publish"),
  subscribe("Subscribe");

  static BrokerResourceDefinitionMethods fromValue(String value) =>
      switch (value) {
        "Connect" => .connect,
        "Publish" => .publish,
        "Subscribe" => .subscribe,
        _ => throw ArgumentError(
          'Unknown BrokerResourceDefinitionMethods value: $value',
        ),
      };
}
