import 'package:pulumi/pulumi.dart' as pulumi;

/// An External Reference allows a Package to reference an external source of additional information, metadata, enumerations, asset identifiers, or downloadable content believed to be relevant to the Package
enum ExternalRefCategoryContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  categoryUnspecified("CATEGORY_UNSPECIFIED"),
  security("SECURITY"),
  packageManager("PACKAGE_MANAGER"),
  persistentId("PERSISTENT_ID"),
  other("OTHER");

  static ExternalRefCategoryContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "CATEGORY_UNSPECIFIED" => .categoryUnspecified,
        "SECURITY" => .security,
        "PACKAGE_MANAGER" => .packageManager,
        "PERSISTENT_ID" => .persistentId,
        "OTHER" => .other,
        _ => throw ArgumentError(
          'Unknown ExternalRefCategoryContaineranalysisV1beta1 value: $value',
        ),
      };
}
