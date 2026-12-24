import 'package:pulumi/pulumi.dart' as pulumi;

/// Defined in CVSS v3
enum CVSSScopeContaineranalysisV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scopeUnspecified("SCOPE_UNSPECIFIED"),
  scopeUnchanged("SCOPE_UNCHANGED"),
  scopeChanged("SCOPE_CHANGED");

  static CVSSScopeContaineranalysisV1alpha1 fromValue(String value) =>
      switch (value) {
        "SCOPE_UNSPECIFIED" => .scopeUnspecified,
        "SCOPE_UNCHANGED" => .scopeUnchanged,
        "SCOPE_CHANGED" => .scopeChanged,
        _ => throw ArgumentError(
          'Unknown CVSSScopeContaineranalysisV1alpha1 value: $value',
        ),
      };
}
