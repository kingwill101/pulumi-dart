// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security policy status of the asset. Data security policy, i.e., readers, writers & owners, should be specified in the lake/zone/asset IAM policy.
class const GoogleCloudDataplexV1AssetSecurityStatusResponse({
  /// Additional information about the current state.
  required final pulumi.Input<String> message,

  /// The current state of the security policy applied to the attached resource.
  required final pulumi.Input<String> state,

  /// Last update time of the status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
