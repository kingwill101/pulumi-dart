import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterBgpAdvertisedGroupsItemComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allSubnets("ALL_SUBNETS");

  static RouterBgpAdvertisedGroupsItemComputeV1 fromValue(String value) =>
      switch (value) {
        "ALL_SUBNETS" => .allSubnets,
        _ => throw ArgumentError(
          'Unknown RouterBgpAdvertisedGroupsItemComputeV1 value: $value',
        ),
      };
}
