import 'package:pulumi/pulumi.dart' as pulumi;

/// The method used to distribute log data to the destination, which can be either random or grouped by log stream.
enum Distribution(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  byLogStream("ByLogStream"),
  random("Random");

  static Distribution fromValue(String value) => switch (value) {
    "ByLogStream" => .byLogStream,
    "Random" => .random,
    _ => throw ArgumentError('Unknown Distribution value: $value'),
  };
}
