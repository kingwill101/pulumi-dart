// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneAssetStatus({
  /// Number of active assets.
  final pulumi.Input<int?>? activeAssets,

  /// Number of assets that are in process of updating the security policy on attached resources.
  final pulumi.Input<int?>? securityPolicyApplyingAssets,

  /// Output only. The time when the zone was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeAssets': ?activeAssets,
      'securityPolicyApplyingAssets': ?securityPolicyApplyingAssets,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeAssets: pulumi.decodeOptionalInput(
        map['activeAssets'],
        pulumi.decodeInt,
      ),
      securityPolicyApplyingAssets: pulumi.decodeOptionalInput(
        map['securityPolicyApplyingAssets'],
        pulumi.decodeInt,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
