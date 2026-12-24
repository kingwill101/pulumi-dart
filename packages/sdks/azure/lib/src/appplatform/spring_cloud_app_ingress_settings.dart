// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudAppIngressSettings({
  /// Specifies how ingress should communicate with this app backend service. Allowed values are `GRPC` and `Default`. Defaults to `Default`.
  final pulumi.Input<String?>? backendProtocol,

  /// Specifies the ingress read time out in seconds. Defaults to `300`.
  final pulumi.Input<int?>? readTimeoutInSeconds,

  /// Specifies the ingress send time out in seconds. Defaults to `60`.
  final pulumi.Input<int?>? sendTimeoutInSeconds,

  /// Specifies the type of the affinity, set this to `Cookie` to enable session affinity. Allowed values are `Cookie` and `None`. Defaults to `None`.
  final pulumi.Input<String?>? sessionAffinity,

  /// Specifies the time in seconds until the cookie expires.
  final pulumi.Input<int?>? sessionCookieMaxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendProtocol': ?backendProtocol,
      'readTimeoutInSeconds': ?readTimeoutInSeconds,
      'sendTimeoutInSeconds': ?sendTimeoutInSeconds,
      'sessionAffinity': ?sessionAffinity,
      'sessionCookieMaxAge': ?sessionCookieMaxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendProtocol: pulumi.decodeOptionalInput(
        map['backendProtocol'],
        pulumi.decodeString,
      ),
      readTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['readTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      sendTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['sendTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      sessionAffinity: pulumi.decodeOptionalInput(
        map['sessionAffinity'],
        pulumi.decodeString,
      ),
      sessionCookieMaxAge: pulumi.decodeOptionalInput(
        map['sessionCookieMaxAge'],
        pulumi.decodeInt,
      ),
    );
  }
}
