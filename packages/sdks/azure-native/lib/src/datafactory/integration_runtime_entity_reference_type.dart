import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this referenced entity.
enum IntegrationRuntimeEntityReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  integrationRuntimeReference("IntegrationRuntimeReference"),
  linkedServiceReference("LinkedServiceReference");

  static IntegrationRuntimeEntityReferenceType fromValue(String value) =>
      switch (value) {
        "IntegrationRuntimeReference" => .integrationRuntimeReference,
        "LinkedServiceReference" => .linkedServiceReference,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeEntityReferenceType value: $value',
        ),
      };
}
