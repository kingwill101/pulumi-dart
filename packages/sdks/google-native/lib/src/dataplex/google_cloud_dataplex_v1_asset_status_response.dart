// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Aggregated status of the underlying assets of a lake or zone.
class const GoogleCloudDataplexV1AssetStatusResponse({
  /// Number of active assets.
  required final pulumi.Input<int> activeAssets,

  /// Number of assets that are in process of updating the security policy on attached resources.
  required final pulumi.Input<int> securityPolicyApplyingAssets,

  /// Last update time of the status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeAssets': activeAssets,
      'securityPolicyApplyingAssets': securityPolicyApplyingAssets,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeAssets: pulumi.decodeInput(map['activeAssets'], pulumi.decodeInt),
      securityPolicyApplyingAssets: pulumi.decodeInput(
        map['securityPolicyApplyingAssets'],
        pulumi.decodeInt,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
