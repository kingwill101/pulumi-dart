import 'package:pulumi/pulumi.dart' as pulumi;

/// SCM type.
enum ScmType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  dropbox("Dropbox"),
  tfs("Tfs"),
  localGit("LocalGit"),
  gitHub("GitHub"),
  codePlexGit("CodePlexGit"),
  codePlexHg("CodePlexHg"),
  bitbucketGit("BitbucketGit"),
  bitbucketHg("BitbucketHg"),
  externalGit("ExternalGit"),
  externalHg("ExternalHg"),
  oneDrive("OneDrive"),
  vSO("VSO"),
  vSTSRM("VSTSRM");

  static ScmType fromValue(String value) => switch (value) {
    "None" => .none,
    "Dropbox" => .dropbox,
    "Tfs" => .tfs,
    "LocalGit" => .localGit,
    "GitHub" => .gitHub,
    "CodePlexGit" => .codePlexGit,
    "CodePlexHg" => .codePlexHg,
    "BitbucketGit" => .bitbucketGit,
    "BitbucketHg" => .bitbucketHg,
    "ExternalGit" => .externalGit,
    "ExternalHg" => .externalHg,
    "OneDrive" => .oneDrive,
    "VSO" => .vSO,
    "VSTSRM" => .vSTSRM,
    _ => throw ArgumentError('Unknown ScmType value: $value'),
  };
}
