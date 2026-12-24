import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows to define a preferred approach for handling inter-region cost in the selection process when using the STANDARD BGP best path selection algorithm. Can be DEFAULT or ADD_COST_TO_MED.
enum NetworkRoutingConfigBgpInterRegionCost(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  addCostToMed("ADD_COST_TO_MED"),
  default_("DEFAULT");

  static NetworkRoutingConfigBgpInterRegionCost fromValue(String value) =>
      switch (value) {
        "ADD_COST_TO_MED" => .addCostToMed,
        "DEFAULT" => .default_,
        _ => throw ArgumentError(
          'Unknown NetworkRoutingConfigBgpInterRegionCost value: $value',
        ),
      };
}
