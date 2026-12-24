import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies what scenario the customer wants this CDN endpoint to optimize for, e.g. Download, Media services. With this information, CDN can apply scenario driven optimization.
enum OptimizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  generalWebDelivery("GeneralWebDelivery"),
  generalMediaStreaming("GeneralMediaStreaming"),
  videoOnDemandMediaStreaming("VideoOnDemandMediaStreaming"),
  largeFileDownload("LargeFileDownload"),
  dynamicSiteAcceleration("DynamicSiteAcceleration");

  static OptimizationType fromValue(String value) => switch (value) {
    "GeneralWebDelivery" => .generalWebDelivery,
    "GeneralMediaStreaming" => .generalMediaStreaming,
    "VideoOnDemandMediaStreaming" => .videoOnDemandMediaStreaming,
    "LargeFileDownload" => .largeFileDownload,
    "DynamicSiteAcceleration" => .dynamicSiteAcceleration,
    _ => throw ArgumentError('Unknown OptimizationType value: $value'),
  };
}
