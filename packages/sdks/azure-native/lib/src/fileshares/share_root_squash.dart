import 'package:pulumi/pulumi.dart' as pulumi;

/// Root squash defines how root users on clients are mapped to the NFS share.
enum ShareRootSquash(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noRootSquash("NoRootSquash"),
  rootSquash("RootSquash"),
  allSquash("AllSquash");

  static ShareRootSquash fromValue(String value) => switch (value) {
    "NoRootSquash" => .noRootSquash,
    "RootSquash" => .rootSquash,
    "AllSquash" => .allSquash,
    _ => throw ArgumentError('Unknown ShareRootSquash value: $value'),
  };
}
