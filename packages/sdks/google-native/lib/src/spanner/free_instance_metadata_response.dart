// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Free instance specific metadata that is kept even after an instance has been upgraded for tracking purposes.
class const FreeInstanceMetadataResponse({
  /// Specifies the expiration behavior of a free instance. The default of ExpireBehavior is `REMOVE_AFTER_GRACE_PERIOD`. This can be modified during or after creation, and before expiration.
  required final pulumi.Input<String> expireBehavior,

  /// Timestamp after which the instance will either be upgraded or scheduled for deletion after a grace period. ExpireBehavior is used to choose between upgrading or scheduling the free instance for deletion. This timestamp is set during the creation of a free instance.
  required final pulumi.Input<String> expireTime,

  /// If present, the timestamp at which the free instance was upgraded to a provisioned instance.
  required final pulumi.Input<String> upgradeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireBehavior': expireBehavior,
      'expireTime': expireTime,
      'upgradeTime': upgradeTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireBehavior: pulumi.decodeInput(
        map['expireBehavior'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      upgradeTime: pulumi.decodeInput(map['upgradeTime'], pulumi.decodeString),
    );
  }
}
