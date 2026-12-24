// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingress configuration payload for Azure Spring Apps resource.
class const IngressConfigResponse({
  /// Ingress read time out in seconds.
  final pulumi.Input<int?>? readTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'readTimeoutInSeconds': ?readTimeoutInSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['readTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
