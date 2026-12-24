import 'package:pulumi/pulumi.dart' as pulumi;

/// CacheMode enum
enum CacheMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lOCALCUSTOMCACHE("LOCAL_CUSTOM_CACHE"),
  lOCALDOCKERLAYERCACHE("LOCAL_DOCKER_LAYER_CACHE"),
  lOCALSOURCECACHE("LOCAL_SOURCE_CACHE");

  static CacheMode fromValue(String value) => switch (value) {
    "LOCAL_CUSTOM_CACHE" => .lOCALCUSTOMCACHE,
    "LOCAL_DOCKER_LAYER_CACHE" => .lOCALDOCKERLAYERCACHE,
    "LOCAL_SOURCE_CACHE" => .lOCALSOURCECACHE,
    _ => throw ArgumentError('Unknown CacheMode value: $value'),
  };
}
