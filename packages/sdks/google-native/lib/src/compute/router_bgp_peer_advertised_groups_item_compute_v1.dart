import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterBgpPeerAdvertisedGroupsItemComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  allSubnets("ALL_SUBNETS");

  static RouterBgpPeerAdvertisedGroupsItemComputeV1 fromValue(String value) =>
      switch (value) {
        "ALL_SUBNETS" => .allSubnets,
        _ => throw ArgumentError(
          'Unknown RouterBgpPeerAdvertisedGroupsItemComputeV1 value: $value',
        ),
      };
}
