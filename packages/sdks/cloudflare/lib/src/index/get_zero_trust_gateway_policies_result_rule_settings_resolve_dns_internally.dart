// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsResolveDnsInternally({
  /// Specify the fallback behavior to apply when the internal DNS response code differs from 'NOERROR' or when the response data contains only CNAME records for 'A' or 'AAAA' queries.
  /// Available values: "none", "publicDns".
  required final pulumi.Input<String> fallback,

  /// Specify the internal DNS view identifier to pass to the internal DNS service.
  required final pulumi.Input<String> viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fallback': fallback, 'viewId': viewId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallback: pulumi.decodeInput(map['fallback'], pulumi.decodeString),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
    );
  }
}
