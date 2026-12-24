import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how changes will be replicated from the source to the target. The default is OneTime.
enum MongoDbReplication(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueOneTime("OneTime"),
  valueContinuous("Continuous");

  static MongoDbReplication fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "OneTime" => .valueOneTime,
    "Continuous" => .valueContinuous,
    _ => throw ArgumentError('Unknown MongoDbReplication value: $value'),
  };
}
