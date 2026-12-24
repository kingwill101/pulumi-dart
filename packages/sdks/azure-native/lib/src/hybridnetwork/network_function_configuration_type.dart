import 'package:pulumi/pulumi.dart' as pulumi;

/// The value which indicates if NF  values are secrets
enum NetworkFunctionConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSecret("Secret"),
  valueOpen("Open");

  static NetworkFunctionConfigurationType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "Secret" => .valueSecret,
        "Open" => .valueOpen,
        _ => throw ArgumentError(
          'Unknown NetworkFunctionConfigurationType value: $value',
        ),
      };
}
