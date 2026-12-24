// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationInstallPatchesWindow({
  /// List of Classification category of patches to be patched. Possible values are `Critical`, `Security`, `UpdateRollup`, `FeaturePack`, `ServicePack`, `Definition`, `Tools` and `Updates`.
  final pulumi.Input<List<String>?>? classificationsToIncludes,

  /// List of KB numbers to be excluded from patching.
  final pulumi.Input<List<String>?>? kbNumbersToExcludes,

  /// List of KB numbers to be included for patching.
  final pulumi.Input<List<String>?>? kbNumbersToIncludes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsToIncludes': ?classificationsToIncludes,
      'kbNumbersToExcludes': ?kbNumbersToExcludes,
      'kbNumbersToIncludes': ?kbNumbersToIncludes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsToIncludes: pulumi.decodeOptionalInput(
        map['classificationsToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kbNumbersToExcludes: pulumi.decodeOptionalInput(
        map['kbNumbersToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kbNumbersToIncludes: pulumi.decodeOptionalInput(
        map['kbNumbersToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
