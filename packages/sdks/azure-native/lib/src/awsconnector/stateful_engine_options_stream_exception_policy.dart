import 'package:pulumi/pulumi.dart' as pulumi;

/// Property streamExceptionPolicy
enum StatefulEngineOptionsStreamExceptionPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  cONTINUE("CONTINUE"),
  dROP("DROP"),
  rEJECT("REJECT");

  static StatefulEngineOptionsStreamExceptionPolicy fromValue(String value) =>
      switch (value) {
        "CONTINUE" => .cONTINUE,
        "DROP" => .dROP,
        "REJECT" => .rEJECT,
        _ => throw ArgumentError(
          'Unknown StatefulEngineOptionsStreamExceptionPolicy value: $value',
        ),
      };
}
