import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of the custom action parameter. Possible values are: String, ConfigurationDataBlob or LogOutputBlob
enum GalleryApplicationCustomActionParameterType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueString("String"),
  valueConfigurationDataBlob("ConfigurationDataBlob"),
  valueLogOutputBlob("LogOutputBlob");

  static GalleryApplicationCustomActionParameterType fromValue(String value) =>
      switch (value) {
        "String" => .valueString,
        "ConfigurationDataBlob" => .valueConfigurationDataBlob,
        "LogOutputBlob" => .valueLogOutputBlob,
        _ => throw ArgumentError(
          'Unknown GalleryApplicationCustomActionParameterType value: $value',
        ),
      };
}
