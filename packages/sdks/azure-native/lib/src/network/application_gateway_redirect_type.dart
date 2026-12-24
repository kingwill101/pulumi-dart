import 'package:pulumi/pulumi.dart' as pulumi;

/// HTTP redirection type.
enum ApplicationGatewayRedirectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePermanent("Permanent"),
  valueFound("Found"),
  valueSeeOther("SeeOther"),
  valueTemporary("Temporary");

  static ApplicationGatewayRedirectType fromValue(String value) =>
      switch (value) {
        "Permanent" => .valuePermanent,
        "Found" => .valueFound,
        "SeeOther" => .valueSeeOther,
        "Temporary" => .valueTemporary,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayRedirectType value: $value',
        ),
      };
}
