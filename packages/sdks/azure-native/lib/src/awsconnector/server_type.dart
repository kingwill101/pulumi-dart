import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bITBUCKET("BITBUCKET"),
  gITHUB("GITHUB"),
  gITHUBENTERPRISE("GITHUB_ENTERPRISE"),
  gITLAB("GITLAB"),
  gITLABSELFMANAGED("GITLAB_SELF_MANAGED");

  static ServerType fromValue(String value) => switch (value) {
    "BITBUCKET" => .bITBUCKET,
    "GITHUB" => .gITHUB,
    "GITHUB_ENTERPRISE" => .gITHUBENTERPRISE,
    "GITLAB" => .gITLAB,
    "GITLAB_SELF_MANAGED" => .gITLABSELFMANAGED,
    _ => throw ArgumentError('Unknown ServerType value: $value'),
  };
}
