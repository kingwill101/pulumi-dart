// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationInstallPatchesLinux({
  /// List of Classification category of patches to be patched. Possible values are `Critical`, `Security` and `Other`.
  final pulumi.Input<List<String>?>? classificationsToIncludes,

  /// List of package names to be excluded from patching.
  final pulumi.Input<List<String>?>? packageNamesMaskToExcludes,

  /// List of package names to be included for patching.
  final pulumi.Input<List<String>?>? packageNamesMaskToIncludes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsToIncludes': ?classificationsToIncludes,
      'packageNamesMaskToExcludes': ?packageNamesMaskToExcludes,
      'packageNamesMaskToIncludes': ?packageNamesMaskToIncludes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsToIncludes: pulumi.decodeOptionalInput(
        map['classificationsToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNamesMaskToExcludes: pulumi.decodeOptionalInput(
        map['packageNamesMaskToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNamesMaskToIncludes: pulumi.decodeOptionalInput(
        map['packageNamesMaskToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
