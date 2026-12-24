import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Address type that needs to be matched.
enum SourceDestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSourceIP("SourceIP"),
  valueDestinationIP("DestinationIP");

  static SourceDestinationType fromValue(String value) => switch (value) {
    "SourceIP" => .valueSourceIP,
    "DestinationIP" => .valueDestinationIP,
    _ => throw ArgumentError('Unknown SourceDestinationType value: $value'),
  };
}
