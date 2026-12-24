// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_header_action_request_headers_to_add.dart';

class const SecurityPolicyRuleHeaderAction({
  /// The list of request headers to add or overwrite if they're already present.
  /// Structure is documented below.
  final pulumi.Input<List<SecurityPolicyRuleHeaderActionRequestHeadersToAdd>?>?
  requestHeadersToAdds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRuleHeaderActionRequestHeadersToAdd>,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleHeaderActionRequestHeadersToAdd,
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
          SecurityPolicyRuleHeaderActionRequestHeadersToAdd.fromMap,
        ),
      ),
    );
  }
}
