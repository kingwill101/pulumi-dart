import 'package:pulumi/pulumi.dart' as pulumi;

/// The allocation policy type.
enum AkriConnectorTemplateAllocationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bucketized("Bucketized");

  static AkriConnectorTemplateAllocationPolicy fromValue(String value) =>
      switch (value) {
        "Bucketized" => .bucketized,
        _ => throw ArgumentError(
          'Unknown AkriConnectorTemplateAllocationPolicy value: $value',
        ),
      };
}
