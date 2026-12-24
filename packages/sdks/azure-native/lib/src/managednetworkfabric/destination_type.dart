import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of destination. Input can be IsolationDomain or Direct.
enum DestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIsolationDomain("IsolationDomain"),
  valueDirect("Direct");

  static DestinationType fromValue(String value) => switch (value) {
    "IsolationDomain" => .valueIsolationDomain,
    "Direct" => .valueDirect,
    _ => throw ArgumentError('Unknown DestinationType value: $value'),
  };
}
