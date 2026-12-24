import 'package:pulumi/pulumi.dart' as pulumi;

/// The strategy to use for dropping messages from the queue.
enum SubscriberMessageDropStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  dropOldest("DropOldest");

  static SubscriberMessageDropStrategy fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "DropOldest" => .dropOldest,
        _ => throw ArgumentError(
          'Unknown SubscriberMessageDropStrategy value: $value',
        ),
      };
}
