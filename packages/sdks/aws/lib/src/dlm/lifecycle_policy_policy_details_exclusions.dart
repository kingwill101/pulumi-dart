// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsExclusions({
  /// Indicates whether to exclude volumes that are attached to instances as the boot volume. To exclude boot volumes, specify `true`.
  final pulumi.Input<bool?>? excludeBootVolumes,

  /// Map specifies whether to exclude volumes that have specific tags.
  final pulumi.Input<Map<String, String>?>? excludeTags,

  /// List specifies the volume types to exclude.
  final pulumi.Input<List<String>?>? excludeVolumeTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeBootVolumes': ?excludeBootVolumes,
      'excludeTags': ?excludeTags,
      'excludeVolumeTypes': ?excludeVolumeTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeBootVolumes: pulumi.decodeOptionalInput(
        map['excludeBootVolumes'],
        pulumi.decodeBool,
      ),
      excludeTags: pulumi.decodeOptionalInput(
        map['excludeTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      excludeVolumeTypes: pulumi.decodeOptionalInput(
        map['excludeVolumeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
