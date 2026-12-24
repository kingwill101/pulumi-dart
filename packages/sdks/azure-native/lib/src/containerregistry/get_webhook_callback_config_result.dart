// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWebhookCallbackConfig.
class const GetWebhookCallbackConfigResult({
  /// Custom headers that will be added to the webhook notifications.
  final Map<String, String>? customHeaders,

  /// The service URI for the webhook to post notifications.
  final String? serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHeaders': ?customHeaders,
      'serviceUri': ?serviceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHeaders: pulumi.decodeOptional(
        map['customHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceUri: pulumi.decodeOptional(map['serviceUri'], pulumi.decodeString),
    );
  }
}
