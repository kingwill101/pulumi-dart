import 'package:pulumi/pulumi.dart' as pulumi;

/// A specific data exfiltration scenario that is disabled for the service.
enum SearchDataExfiltrationProtection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  blockAll("BlockAll");

  static SearchDataExfiltrationProtection fromValue(String value) =>
      switch (value) {
        "BlockAll" => .blockAll,
        _ => throw ArgumentError(
          'Unknown SearchDataExfiltrationProtection value: $value',
        ),
      };
}
