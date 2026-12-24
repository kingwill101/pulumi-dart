// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties for patching a Windows machine.
class const InputWindowsParametersResponse({
  /// Classification category of patches to be patched. Allowed values are 'Critical', 'Security', 'UpdateRollup', 'FeaturePack', 'ServicePack', 'Definition', 'Tools', and 'Updates'.
  final pulumi.Input<List<String>?>? classificationsToInclude,

  /// Exclude patches which need reboot
  final pulumi.Input<bool?>? excludeKbsRequiringReboot,

  /// Windows KBID to be excluded for patching.
  final pulumi.Input<List<String>?>? kbNumbersToExclude,

  /// Windows KBID to be included for patching.
  final pulumi.Input<List<String>?>? kbNumbersToInclude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsToInclude': ?classificationsToInclude,
      'excludeKbsRequiringReboot': ?excludeKbsRequiringReboot,
      'kbNumbersToExclude': ?kbNumbersToExclude,
      'kbNumbersToInclude': ?kbNumbersToInclude,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsToInclude: pulumi.decodeOptionalInput(
        map['classificationsToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeKbsRequiringReboot: pulumi.decodeOptionalInput(
        map['excludeKbsRequiringReboot'],
        pulumi.decodeBool,
      ),
      kbNumbersToExclude: pulumi.decodeOptionalInput(
        map['kbNumbersToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kbNumbersToInclude: pulumi.decodeOptionalInput(
        map['kbNumbersToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
