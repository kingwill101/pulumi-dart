// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolClientRefreshTokenRotation({
  /// (Required) The state of refresh token rotation for the current app client. Valid values are `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> feature,

  /// (Optional) A period of time in seconds that the user has to use the old refresh token before it is invalidated. Valid values are between `0` and `60`.
  required final pulumi.Input<int> retryGracePeriodSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'feature': feature,
      'retryGracePeriodSeconds': retryGracePeriodSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      feature: pulumi.decodeInput(map['feature'], pulumi.decodeString),
      retryGracePeriodSeconds: pulumi.decodeInput(
        map['retryGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
