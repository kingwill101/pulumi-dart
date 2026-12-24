// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_http_header_action_http_header_option_response_compute_v1.dart';

class const SecurityPolicyRuleHttpHeaderActionResponseComputeV1({
  /// The list of request headers to add or overwrite if they're already present.
  required final pulumi.Input<
    List<SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionResponseComputeV1>
  >
  requestHeadersToAdds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdds':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdds: pulumi.decodeInput(
        map['requestHeadersToAdds'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleHttpHeaderActionHttpHeaderOptionResponseComputeV1
              .fromMap,
        ),
      ),
    );
  }
}
