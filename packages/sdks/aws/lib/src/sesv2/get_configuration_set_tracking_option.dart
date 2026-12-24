// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetTrackingOption({
  /// Domain used for tracking open and click events.
  required final pulumi.Input<String> customRedirectDomain,

  /// HTTPS policy used for tracking open and click events. Valid values are `REQUIRE`, `REQUIRE_OPEN_ONLY`, or `OPTIONAL`.
  required final pulumi.Input<String> httpsPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRedirectDomain': customRedirectDomain,
      'httpsPolicy': httpsPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRedirectDomain: pulumi.decodeInput(
        map['customRedirectDomain'],
        pulumi.decodeString,
      ),
      httpsPolicy: pulumi.decodeInput(map['httpsPolicy'], pulumi.decodeString),
    );
  }
}
