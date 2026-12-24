import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterBgpAdvertisedGroupsItemComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allSubnets("ALL_SUBNETS");

  static RouterBgpAdvertisedGroupsItemComputeBeta fromValue(String value) =>
      switch (value) {
        "ALL_SUBNETS" => .allSubnets,
        _ => throw ArgumentError(
          'Unknown RouterBgpAdvertisedGroupsItemComputeBeta value: $value',
        ),
      };
}
