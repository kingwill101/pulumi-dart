import 'package:pulumi/pulumi.dart' as pulumi;

/// The Compute Instance Authorization type. Available values are personal (default).
enum ComputeInstanceAuthorizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  personal("personal");

  static ComputeInstanceAuthorizationType fromValue(String value) =>
      switch (value) {
        "personal" => .personal,
        _ => throw ArgumentError(
          'Unknown ComputeInstanceAuthorizationType value: $value',
        ),
      };
}
