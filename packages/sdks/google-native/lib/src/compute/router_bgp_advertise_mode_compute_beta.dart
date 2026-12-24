import 'package:pulumi/pulumi.dart' as pulumi;

/// User-specified flag to indicate which mode to use for advertisement. The options are DEFAULT or CUSTOM.
enum RouterBgpAdvertiseModeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("CUSTOM"),
  default_("DEFAULT");

  static RouterBgpAdvertiseModeComputeBeta fromValue(String value) =>
      switch (value) {
        "CUSTOM" => .custom,
        "DEFAULT" => .default_,
        _ => throw ArgumentError(
          'Unknown RouterBgpAdvertiseModeComputeBeta value: $value',
        ),
      };
}
