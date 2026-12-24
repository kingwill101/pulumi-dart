import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed application definition artifact name.
enum ApplicationDefinitionArtifactName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueApplicationResourceTemplate("ApplicationResourceTemplate"),
  valueCreateUiDefinition("CreateUiDefinition"),
  valueMainTemplateParameters("MainTemplateParameters");

  static ApplicationDefinitionArtifactName fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "ApplicationResourceTemplate" => .valueApplicationResourceTemplate,
        "CreateUiDefinition" => .valueCreateUiDefinition,
        "MainTemplateParameters" => .valueMainTemplateParameters,
        _ => throw ArgumentError(
          'Unknown ApplicationDefinitionArtifactName value: $value',
        ),
      };
}
