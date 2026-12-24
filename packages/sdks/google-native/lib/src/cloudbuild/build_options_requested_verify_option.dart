import 'package:pulumi/pulumi.dart' as pulumi;

/// Requested verifiability options.
enum BuildOptionsRequestedVerifyOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notVerified("NOT_VERIFIED"),
  verified("VERIFIED");

  static BuildOptionsRequestedVerifyOption fromValue(String value) =>
      switch (value) {
        "NOT_VERIFIED" => .notVerified,
        "VERIFIED" => .verified,
        _ => throw ArgumentError(
          'Unknown BuildOptionsRequestedVerifyOption value: $value',
        ),
      };
}
