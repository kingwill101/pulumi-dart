import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of source control service.
enum SourceControlType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGithub("Github"),
  valueVisualStudioTeamService("VisualStudioTeamService");

  static SourceControlType fromValue(String value) => switch (value) {
    "Github" => .valueGithub,
    "VisualStudioTeamService" => .valueVisualStudioTeamService,
    _ => throw ArgumentError('Unknown SourceControlType value: $value'),
  };
}
