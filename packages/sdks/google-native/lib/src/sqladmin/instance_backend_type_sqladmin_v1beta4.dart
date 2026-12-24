import 'package:pulumi/pulumi.dart' as pulumi;

/// The backend type. `SECOND_GEN`: Cloud SQL database instance. `EXTERNAL`: A database server that is not managed by Google. This property is read-only; use the `tier` property in the `settings` object to determine the database type.
enum InstanceBackendTypeSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlBackendTypeUnspecified("SQL_BACKEND_TYPE_UNSPECIFIED"),
  firstGen("FIRST_GEN"),
  secondGen("SECOND_GEN"),
  external("EXTERNAL");

  static InstanceBackendTypeSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_BACKEND_TYPE_UNSPECIFIED" => .sqlBackendTypeUnspecified,
        "FIRST_GEN" => .firstGen,
        "SECOND_GEN" => .secondGen,
        "EXTERNAL" => .external,
        _ => throw ArgumentError(
          'Unknown InstanceBackendTypeSqladminV1beta4 value: $value',
        ),
      };
}
