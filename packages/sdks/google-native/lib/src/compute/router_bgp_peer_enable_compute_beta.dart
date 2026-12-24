import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the BGP peer connection. If set to FALSE, any active session with the peer is terminated and all associated routing information is removed. If set to TRUE, the peer connection can be established with routing information. The default is TRUE.
enum RouterBgpPeerEnableComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  false_("FALSE"),
  true_("TRUE");

  static RouterBgpPeerEnableComputeBeta fromValue(String value) =>
      switch (value) {
        "FALSE" => .false_,
        "TRUE" => .true_,
        _ => throw ArgumentError(
          'Unknown RouterBgpPeerEnableComputeBeta value: $value',
        ),
      };
}
