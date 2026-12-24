import 'package:pulumi/pulumi.dart' as pulumi;

/// Things like URL, Email, Currency, Timestamp (rather than string, int64...)
enum EnterpriseCrmEventbusProtoAttributesDataType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataTypeUnspecified("DATA_TYPE_UNSPECIFIED"),
  email("EMAIL"),
  url("URL"),
  currency("CURRENCY"),
  timestamp("TIMESTAMP"),
  domainName("DOMAIN_NAME");

  static EnterpriseCrmEventbusProtoAttributesDataType fromValue(String value) =>
      switch (value) {
        "DATA_TYPE_UNSPECIFIED" => .dataTypeUnspecified,
        "EMAIL" => .email,
        "URL" => .url,
        "CURRENCY" => .currency,
        "TIMESTAMP" => .timestamp,
        "DOMAIN_NAME" => .domainName,
        _ => throw ArgumentError(
          'Unknown EnterpriseCrmEventbusProtoAttributesDataType value: $value',
        ),
      };
}
