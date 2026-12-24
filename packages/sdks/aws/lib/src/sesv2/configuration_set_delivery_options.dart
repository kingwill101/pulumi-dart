// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetDeliveryOptions({
  /// Maximum amount of time, in seconds, that Amazon SES API v2 will attempt delivery of email. If specified, the value must be greater than or equal to 300 seconds (5 minutes) and less than or equal to 50400 seconds (840 minutes).
  final pulumi.Input<int?>? maxDeliverySeconds,

  /// Name of the dedicated IP pool to associate with the configuration set.
  final pulumi.Input<String?>? sendingPoolName,

  /// Whether messages that use the configuration set are required to use TLS. Valid values: `REQUIRE`, `OPTIONAL`.
  final pulumi.Input<String?>? tlsPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDeliverySeconds': ?maxDeliverySeconds,
      'sendingPoolName': ?sendingPoolName,
      'tlsPolicy': ?tlsPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDeliverySeconds: pulumi.decodeOptionalInput(
        map['maxDeliverySeconds'],
        pulumi.decodeInt,
      ),
      sendingPoolName: pulumi.decodeOptionalInput(
        map['sendingPoolName'],
        pulumi.decodeString,
      ),
      tlsPolicy: pulumi.decodeOptionalInput(
        map['tlsPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
