// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkSettingsNetworkSettings({
  /// The ingress settings for version or service.
  /// Default value is `INGRESS_TRAFFIC_ALLOWED_UNSPECIFIED`.
  /// Possible values are: `INGRESS_TRAFFIC_ALLOWED_UNSPECIFIED`, `INGRESS_TRAFFIC_ALLOWED_ALL`, `INGRESS_TRAFFIC_ALLOWED_INTERNAL_ONLY`, `INGRESS_TRAFFIC_ALLOWED_INTERNAL_AND_LB`.
  final pulumi.Input<String?>? ingressTrafficAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ingressTrafficAllowed': ?ingressTrafficAllowed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressTrafficAllowed: pulumi.decodeOptionalInput(
        map['ingressTrafficAllowed'],
        pulumi.decodeString,
      ),
    );
  }
}
