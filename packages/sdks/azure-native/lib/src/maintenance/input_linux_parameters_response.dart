// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties for patching a Linux machine.
class const InputLinuxParametersResponse({
  /// Classification category of patches to be patched. Allowed values are 'Critical', 'Security', and 'Other'.
  final pulumi.Input<List<String>?>? classificationsToInclude,

  /// Package names to be excluded for patching.
  final pulumi.Input<List<String>?>? packageNameMasksToExclude,

  /// Package names to be included for patching.
  final pulumi.Input<List<String>?>? packageNameMasksToInclude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsToInclude': ?classificationsToInclude,
      'packageNameMasksToExclude': ?packageNameMasksToExclude,
      'packageNameMasksToInclude': ?packageNameMasksToInclude,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsToInclude: pulumi.decodeOptionalInput(
        map['classificationsToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNameMasksToExclude: pulumi.decodeOptionalInput(
        map['packageNameMasksToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packageNameMasksToInclude: pulumi.decodeOptionalInput(
        map['packageNameMasksToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
