import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the resource.
enum KnownDataCollectionEndpointResourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinux("Linux"),
  valueWindows("Windows");

  static KnownDataCollectionEndpointResourceKind fromValue(String value) =>
      switch (value) {
        "Linux" => .valueLinux,
        "Windows" => .valueWindows,
        _ => throw ArgumentError(
          'Unknown KnownDataCollectionEndpointResourceKind value: $value',
        ),
      };
}
