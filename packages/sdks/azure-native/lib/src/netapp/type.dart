import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of quota
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefaultUserQuota("DefaultUserQuota"),
  valueDefaultGroupQuota("DefaultGroupQuota"),
  valueIndividualUserQuota("IndividualUserQuota"),
  valueIndividualGroupQuota("IndividualGroupQuota");

  static Type fromValue(String value) => switch (value) {
    "DefaultUserQuota" => .valueDefaultUserQuota,
    "DefaultGroupQuota" => .valueDefaultGroupQuota,
    "IndividualUserQuota" => .valueIndividualUserQuota,
    "IndividualGroupQuota" => .valueIndividualGroupQuota,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
