import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope at which the operator will be installed.
enum OperatorScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCluster("cluster"),
  valueNamespace("namespace");

  static OperatorScopeType fromValue(String value) => switch (value) {
    "cluster" => .valueCluster,
    "namespace" => .valueNamespace,
    _ => throw ArgumentError('Unknown OperatorScopeType value: $value'),
  };
}
