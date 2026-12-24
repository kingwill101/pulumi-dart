import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope at which the operator will be installed.
enum ScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCluster("cluster"),
  valueNamespace("namespace");

  static ScopeType fromValue(String value) => switch (value) {
    "cluster" => .valueCluster,
    "namespace" => .valueNamespace,
    _ => throw ArgumentError('Unknown ScopeType value: $value'),
  };
}
