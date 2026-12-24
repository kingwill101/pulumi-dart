import 'package:pulumi/pulumi.dart' as pulumi;

/// User-specified flag to indicate which mode to use for advertisement.
enum RouterBgpPeerAdvertiseModeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("CUSTOM"),
  default_("DEFAULT");

  static RouterBgpPeerAdvertiseModeComputeV1 fromValue(String value) =>
      switch (value) {
        "CUSTOM" => .custom,
        "DEFAULT" => .default_,
        _ => throw ArgumentError(
          'Unknown RouterBgpPeerAdvertiseModeComputeV1 value: $value',
        ),
      };
}
