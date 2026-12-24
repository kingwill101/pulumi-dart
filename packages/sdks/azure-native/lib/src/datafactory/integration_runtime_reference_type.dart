import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of integration runtime.
enum IntegrationRuntimeReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  integrationRuntimeReference("IntegrationRuntimeReference");

  static IntegrationRuntimeReferenceType fromValue(String value) =>
      switch (value) {
        "IntegrationRuntimeReference" => .integrationRuntimeReference,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeReferenceType value: $value',
        ),
      };
}
