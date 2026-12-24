import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action that the clients can perform on the broker: Connect, Publish or Subscribe.
enum ResourceInfoDefinitionMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connect("Connect"),
  publish("Publish"),
  subscribe("Subscribe");

  static ResourceInfoDefinitionMethods fromValue(String value) =>
      switch (value) {
        "Connect" => .connect,
        "Publish" => .publish,
        "Subscribe" => .subscribe,
        _ => throw ArgumentError(
          'Unknown ResourceInfoDefinitionMethods value: $value',
        ),
      };
}
