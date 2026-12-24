import 'package:pulumi/pulumi.dart' as pulumi;

/// A value to describe how the outbound dependencies of a HDInsight cluster are managed. 'Managed' means that the outbound dependencies are managed by the HDInsight service. 'External' means that the outbound dependencies are managed by a customer specific solution.
enum OutboundDependenciesManagedType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManaged("Managed"),
  valueExternal("External");

  static OutboundDependenciesManagedType fromValue(String value) =>
      switch (value) {
        "Managed" => .valueManaged,
        "External" => .valueExternal,
        _ => throw ArgumentError(
          'Unknown OutboundDependenciesManagedType value: $value',
        ),
      };
}
