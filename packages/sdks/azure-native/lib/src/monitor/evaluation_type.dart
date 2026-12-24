import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how the SLI is evaluated—either based on request counts or time windows.
enum EvaluationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  windowBased("WindowBased"),
  requestBased("RequestBased");

  static EvaluationType fromValue(String value) => switch (value) {
    "WindowBased" => .windowBased,
    "RequestBased" => .requestBased,
    _ => throw ArgumentError('Unknown EvaluationType value: $value'),
  };
}
