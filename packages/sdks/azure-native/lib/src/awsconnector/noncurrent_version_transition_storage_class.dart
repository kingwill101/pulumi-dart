import 'package:pulumi/pulumi.dart' as pulumi;

/// The class of storage used to store the object.
enum NoncurrentVersionTransitionStorageClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEEPARCHIVE("DEEP_ARCHIVE"),
  gLACIER("GLACIER"),
  gLACIERIR("GLACIER_IR"),
  iNTELLIGENTTIERING("INTELLIGENT_TIERING"),
  oNEZONEIA("ONEZONE_IA"),
  sTANDARDIA("STANDARD_IA");

  static NoncurrentVersionTransitionStorageClass fromValue(String value) =>
      switch (value) {
        "DEEP_ARCHIVE" => .dEEPARCHIVE,
        "GLACIER" => .gLACIER,
        "GLACIER_IR" => .gLACIERIR,
        "INTELLIGENT_TIERING" => .iNTELLIGENTTIERING,
        "ONEZONE_IA" => .oNEZONEIA,
        "STANDARD_IA" => .sTANDARDIA,
        _ => throw ArgumentError(
          'Unknown NoncurrentVersionTransitionStorageClass value: $value',
        ),
      };
}
