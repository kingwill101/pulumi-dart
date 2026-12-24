// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsParameters({
  /// Indicates whether to exclude the root volume from snapshots created using CreateSnapshots. The default is `false`.
  final pulumi.Input<bool?>? excludeBootVolume,

  /// Map specifies whether to exclude volumes that have specific tags.
  final pulumi.Input<Map<String, String>?>? excludeDataVolumeTags,

  /// Applies to AMI lifecycle policies only. Indicates whether targeted instances are rebooted when the lifecycle policy runs. `true` indicates that targeted instances are not rebooted when the policy runs. `false` indicates that target instances are rebooted when the policy runs. The default is `true` (instances are not rebooted).
  final pulumi.Input<bool?>? noReboot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeBootVolume': ?excludeBootVolume,
      'excludeDataVolumeTags': ?excludeDataVolumeTags,
      'noReboot': ?noReboot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeBootVolume: pulumi.decodeOptionalInput(
        map['excludeBootVolume'],
        pulumi.decodeBool,
      ),
      excludeDataVolumeTags: pulumi.decodeOptionalInput(
        map['excludeDataVolumeTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      noReboot: pulumi.decodeOptionalInput(map['noReboot'], pulumi.decodeBool),
    );
  }
}
