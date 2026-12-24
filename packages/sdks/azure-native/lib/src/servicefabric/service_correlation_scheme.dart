import 'package:pulumi/pulumi.dart' as pulumi;

/// The ServiceCorrelationScheme which describes the relationship between this service and the service specified via ServiceName.
enum ServiceCorrelationScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlignedAffinity("AlignedAffinity"),
  valueNonAlignedAffinity("NonAlignedAffinity");

  static ServiceCorrelationScheme fromValue(String value) => switch (value) {
    "AlignedAffinity" => .valueAlignedAffinity,
    "NonAlignedAffinity" => .valueNonAlignedAffinity,
    _ => throw ArgumentError('Unknown ServiceCorrelationScheme value: $value'),
  };
}
