import 'package:pulumi/pulumi.dart' as pulumi;

/// Unique name for the Managed CCF.
enum LanguageRuntime(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCPP("CPP"),
  valueJS("JS");

  static LanguageRuntime fromValue(String value) => switch (value) {
    "CPP" => .valueCPP,
    "JS" => .valueJS,
    _ => throw ArgumentError('Unknown LanguageRuntime value: $value'),
  };
}
