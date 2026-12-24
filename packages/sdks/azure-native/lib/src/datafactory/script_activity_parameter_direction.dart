import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction of the parameter.
enum ScriptActivityParameterDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInput("Input"),
  valueOutput("Output"),
  valueInputOutput("InputOutput");

  static ScriptActivityParameterDirection fromValue(String value) =>
      switch (value) {
        "Input" => .valueInput,
        "Output" => .valueOutput,
        "InputOutput" => .valueInputOutput,
        _ => throw ArgumentError(
          'Unknown ScriptActivityParameterDirection value: $value',
        ),
      };
}
