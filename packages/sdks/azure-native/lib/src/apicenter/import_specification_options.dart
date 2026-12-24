import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the specification should be imported along with metadata.
enum ImportSpecificationOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  never_("never"),
  onDemand("ondemand"),
  always("always");

  static ImportSpecificationOptions fromValue(String value) => switch (value) {
    "never" => .never_,
    "ondemand" => .onDemand,
    "always" => .always,
    _ => throw ArgumentError(
      'Unknown ImportSpecificationOptions value: $value',
    ),
  };
}
