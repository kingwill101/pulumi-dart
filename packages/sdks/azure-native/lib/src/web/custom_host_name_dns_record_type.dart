import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom DNS record type.
enum CustomHostNameDnsRecordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCName("CName"),
  valueA("A");

  static CustomHostNameDnsRecordType fromValue(String value) => switch (value) {
    "CName" => .valueCName,
    "A" => .valueA,
    _ => throw ArgumentError(
      'Unknown CustomHostNameDnsRecordType value: $value',
    ),
  };
}
