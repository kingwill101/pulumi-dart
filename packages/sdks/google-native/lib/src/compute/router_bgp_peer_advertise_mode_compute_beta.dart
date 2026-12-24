import 'package:pulumi/pulumi.dart' as pulumi;

/// User-specified flag to indicate which mode to use for advertisement.
enum RouterBgpPeerAdvertiseModeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("CUSTOM"),
  default_("DEFAULT");

  static RouterBgpPeerAdvertiseModeComputeBeta fromValue(String value) =>
      switch (value) {
        "CUSTOM" => .custom,
        "DEFAULT" => .default_,
        _ => throw ArgumentError(
          'Unknown RouterBgpPeerAdvertiseModeComputeBeta value: $value',
        ),
      };
}
