// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'waf_security_policy_response.dart';

/// SecurityPolicyConfigurations Subresource of Traffic Controller.
class const SecurityPolicyConfigurationsResponse({
  /// Contains reference to a WAF-type security policy.
  final pulumi.Input<WafSecurityPolicyResponse?>? wafSecurityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafSecurityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WafSecurityPolicyResponse,
            Map<String, dynamic>
          >(wafSecurityPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafSecurityPolicy: pulumi.decodeOptionalObjectInput(
        map['wafSecurityPolicy'],
        WafSecurityPolicyResponse.fromMap,
      ),
    );
  }
}
