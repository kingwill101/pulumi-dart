import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterBgpPeerAdvertisedGroupsItemComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  allSubnets("ALL_SUBNETS");

  static RouterBgpPeerAdvertisedGroupsItemComputeBeta fromValue(String value) =>
      switch (value) {
        "ALL_SUBNETS" => .allSubnets,
        _ => throw ArgumentError(
          'Unknown RouterBgpPeerAdvertisedGroupsItemComputeBeta value: $value',
        ),
      };
}
