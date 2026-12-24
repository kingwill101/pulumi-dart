import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of response errors for real user requests for which origin will be deemed unhealthy
enum ResponseBasedDetectedErrorTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueTcpErrorsOnly("TcpErrorsOnly"),
  valueTcpAndHttpErrors("TcpAndHttpErrors");

  static ResponseBasedDetectedErrorTypes fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "TcpErrorsOnly" => .valueTcpErrorsOnly,
        "TcpAndHttpErrors" => .valueTcpAndHttpErrors,
        _ => throw ArgumentError(
          'Unknown ResponseBasedDetectedErrorTypes value: $value',
        ),
      };
}
