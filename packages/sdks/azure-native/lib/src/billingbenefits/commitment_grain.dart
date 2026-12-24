import 'package:pulumi/pulumi.dart' as pulumi;

/// The grain of the commitment.
enum CommitmentGrain(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hourly("Hourly"),
  fullTerm("FullTerm"),
  unknown("Unknown");

  static CommitmentGrain fromValue(String value) => switch (value) {
    "Hourly" => .hourly,
    "FullTerm" => .fullTerm,
    "Unknown" => .unknown,
    _ => throw ArgumentError('Unknown CommitmentGrain value: $value'),
  };
}
