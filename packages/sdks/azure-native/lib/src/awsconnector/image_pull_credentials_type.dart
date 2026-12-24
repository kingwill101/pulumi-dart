import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ImagePullCredentialsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cODEBUILD("CODEBUILD"),
  sERVICEROLE("SERVICE_ROLE");

  static ImagePullCredentialsType fromValue(String value) => switch (value) {
    "CODEBUILD" => .cODEBUILD,
    "SERVICE_ROLE" => .sERVICEROLE,
    _ => throw ArgumentError('Unknown ImagePullCredentialsType value: $value'),
  };
}
