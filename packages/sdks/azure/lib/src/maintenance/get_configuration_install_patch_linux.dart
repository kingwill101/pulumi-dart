// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationInstallPatchLinux({
  /// List of Classification category of patches to be patched.
  required final pulumi.Input<List<String>> classificationsToIncludes,

  /// List of package names to be excluded from patching.
  required final pulumi.Input<List<String>> packageNamesMaskToExcludes,

  /// List of package names to be included for patching.
  required final pulumi.Input<List<String>> packageNamesMaskToIncludes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsToIncludes': classificationsToIncludes,
      'packageNamesMaskToExcludes': packageNamesMaskToExcludes,
      'packageNamesMaskToIncludes': packageNamesMaskToIncludes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsToIncludes: pulumi.decodeInput(
        map['classificationsToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNamesMaskToExcludes: pulumi.decodeInput(
        map['packageNamesMaskToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNamesMaskToIncludes: pulumi.decodeInput(
        map['packageNamesMaskToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
