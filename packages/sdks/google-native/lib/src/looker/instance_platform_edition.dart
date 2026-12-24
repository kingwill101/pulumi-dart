import 'package:pulumi/pulumi.dart' as pulumi;

/// Platform edition.
enum InstancePlatformEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  platformEditionUnspecified("PLATFORM_EDITION_UNSPECIFIED"),
  lookerCoreTrial("LOOKER_CORE_TRIAL"),
  lookerCoreStandard("LOOKER_CORE_STANDARD"),
  lookerCoreStandardAnnual("LOOKER_CORE_STANDARD_ANNUAL"),
  lookerCoreEnterpriseAnnual("LOOKER_CORE_ENTERPRISE_ANNUAL"),
  lookerCoreEmbedAnnual("LOOKER_CORE_EMBED_ANNUAL");

  static InstancePlatformEdition fromValue(String value) => switch (value) {
    "PLATFORM_EDITION_UNSPECIFIED" => .platformEditionUnspecified,
    "LOOKER_CORE_TRIAL" => .lookerCoreTrial,
    "LOOKER_CORE_STANDARD" => .lookerCoreStandard,
    "LOOKER_CORE_STANDARD_ANNUAL" => .lookerCoreStandardAnnual,
    "LOOKER_CORE_ENTERPRISE_ANNUAL" => .lookerCoreEnterpriseAnnual,
    "LOOKER_CORE_EMBED_ANNUAL" => .lookerCoreEmbedAnnual,
    _ => throw ArgumentError('Unknown InstancePlatformEdition value: $value'),
  };
}
