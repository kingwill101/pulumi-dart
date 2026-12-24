// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a push delivery endpoint.
class const PushConfigPubsubV1beta1a({
  /// A URL locating the endpoint to which messages should be pushed. For example, a Webhook endpoint might use "https://example.com/push".
  final pulumi.Input<String?>? pushEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pushEndpoint': ?pushEndpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pushEndpoint: pulumi.decodeOptionalInput(
        map['pushEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
