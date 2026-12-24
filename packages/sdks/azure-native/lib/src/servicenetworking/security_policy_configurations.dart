// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'waf_security_policy.dart';

/// SecurityPolicyConfigurations Subresource of Traffic Controller.
class const SecurityPolicyConfigurations({
  /// Contains reference to a WAF-type security policy.
  final pulumi.Input<WafSecurityPolicy?>? wafSecurityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafSecurityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WafSecurityPolicy,
            Map<String, dynamic>
          >(wafSecurityPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafSecurityPolicy: pulumi.decodeOptionalObjectInput(
        map['wafSecurityPolicy'],
        WafSecurityPolicy.fromMap,
      ),
    );
  }
}
