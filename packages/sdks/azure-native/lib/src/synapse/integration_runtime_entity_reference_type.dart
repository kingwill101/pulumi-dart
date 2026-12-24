import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this referenced entity.
enum IntegrationRuntimeEntityReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIntegrationRuntimeReference("IntegrationRuntimeReference"),
  valueLinkedServiceReference("LinkedServiceReference");

  static IntegrationRuntimeEntityReferenceType fromValue(String value) =>
      switch (value) {
        "IntegrationRuntimeReference" => .valueIntegrationRuntimeReference,
        "LinkedServiceReference" => .valueLinkedServiceReference,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeEntityReferenceType value: $value',
        ),
      };
}
