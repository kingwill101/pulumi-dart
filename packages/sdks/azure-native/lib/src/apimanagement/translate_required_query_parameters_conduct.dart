import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy of translating required query parameters to template ones. By default has value 'template'. Possible values: 'template', 'query'
enum TranslateRequiredQueryParametersConduct(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  template("template"),
  query("query");

  static TranslateRequiredQueryParametersConduct fromValue(String value) =>
      switch (value) {
        "template" => .template,
        "query" => .query,
        _ => throw ArgumentError(
          'Unknown TranslateRequiredQueryParametersConduct value: $value',
        ),
      };
}
