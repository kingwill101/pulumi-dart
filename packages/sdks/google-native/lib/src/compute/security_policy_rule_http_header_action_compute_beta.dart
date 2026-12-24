// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_http_header_action_http_header_option_compute_beta.dart';

class const SecurityPolicyRuleHttpHeaderActionComputeBeta({
  /// The list of request headers to add or overwrite if they're already present.
  final pulumi.Input<
    List<SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionComputeBeta>?
  >?
  requestHeadersToAdds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionComputeBeta>,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdds: pulumi.decodeOptionalInput(
        map['requestHeadersToAdds'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionComputeBeta.fromMap,
        ),
      ),
    );
  }
}
