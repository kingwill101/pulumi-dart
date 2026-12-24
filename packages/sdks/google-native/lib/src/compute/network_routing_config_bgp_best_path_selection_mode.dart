import 'package:pulumi/pulumi.dart' as pulumi;

/// The BGP best path selection algorithm to be employed within this network for dynamic routes learned by Cloud Routers. Can be LEGACY (default) or STANDARD.
enum NetworkRoutingConfigBgpBestPathSelectionMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  legacy("LEGACY"),
  standard("STANDARD");

  static NetworkRoutingConfigBgpBestPathSelectionMode fromValue(String value) =>
      switch (value) {
        "LEGACY" => .legacy,
        "STANDARD" => .standard,
        _ => throw ArgumentError(
          'Unknown NetworkRoutingConfigBgpBestPathSelectionMode value: $value',
        ),
      };
}
