import 'package:pulumi/pulumi.dart' as pulumi;

/// The SSIS store type of source, only SSIS catalog is supported now in DMS (classic)
enum SsisStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSsisCatalog("SsisCatalog");

  static SsisStoreType fromValue(String value) => switch (value) {
    "SsisCatalog" => .valueSsisCatalog,
    _ => throw ArgumentError('Unknown SsisStoreType value: $value'),
  };
}
