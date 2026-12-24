import 'package:pulumi/pulumi.dart' as pulumi;

/// Either NO_ROOT_SQUASH, for allowing root access on the exported directory, or ROOT_SQUASH, for not allowing root access. The default is NO_ROOT_SQUASH.
enum NfsExportOptionsSquashModeFileV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  squashModeUnspecified("SQUASH_MODE_UNSPECIFIED"),
  noRootSquash("NO_ROOT_SQUASH"),
  rootSquash("ROOT_SQUASH");

  static NfsExportOptionsSquashModeFileV1beta1 fromValue(String value) =>
      switch (value) {
        "SQUASH_MODE_UNSPECIFIED" => .squashModeUnspecified,
        "NO_ROOT_SQUASH" => .noRootSquash,
        "ROOT_SQUASH" => .rootSquash,
        _ => throw ArgumentError(
          'Unknown NfsExportOptionsSquashModeFileV1beta1 value: $value',
        ),
      };
}
