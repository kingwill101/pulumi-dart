import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the resource.
enum KnownDataCollectionRuleResourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinux("Linux"),
  valueWindows("Windows");

  static KnownDataCollectionRuleResourceKind fromValue(String value) =>
      switch (value) {
        "Linux" => .valueLinux,
        "Windows" => .valueWindows,
        _ => throw ArgumentError(
          'Unknown KnownDataCollectionRuleResourceKind value: $value',
        ),
      };
}
