import 'package:pulumi/pulumi.dart' as pulumi;

/// Diagnostic Destination.
enum DiagnosticDestination(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  communityOnly("CommunityOnly"),
  enclaveOnly("EnclaveOnly"),
  both("Both");

  static DiagnosticDestination fromValue(String value) => switch (value) {
    "CommunityOnly" => .communityOnly,
    "EnclaveOnly" => .enclaveOnly,
    "Both" => .both,
    _ => throw ArgumentError('Unknown DiagnosticDestination value: $value'),
  };
}
