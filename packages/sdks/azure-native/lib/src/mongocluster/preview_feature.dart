import 'package:pulumi/pulumi.dart' as pulumi;

/// Preview features that can be enabled on a mongo cluster.
enum PreviewFeature(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  geoReplicas("GeoReplicas");

  static PreviewFeature fromValue(String value) => switch (value) {
    "GeoReplicas" => .geoReplicas,
    _ => throw ArgumentError('Unknown PreviewFeature value: $value'),
  };
}
