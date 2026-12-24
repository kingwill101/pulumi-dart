// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig({
  /// Rate limit key name applicable only for the following key types: HTTP_HEADER -- Name of the HTTP header whose value is taken as the key value. HTTP_COOKIE -- Name of the HTTP cookie whose value is taken as the key value.
  required final pulumi.Input<String> enforceOnKeyName,

  /// Determines the key to enforce the rateLimitThreshold on
  required final pulumi.Input<String> enforceOnKeyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforceOnKeyName': enforceOnKeyName,
      'enforceOnKeyType': enforceOnKeyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforceOnKeyName: pulumi.decodeInput(
        map['enforceOnKeyName'],
        pulumi.decodeString,
      ),
      enforceOnKeyType: pulumi.decodeInput(
        map['enforceOnKeyType'],
        pulumi.decodeString,
      ),
    );
  }
}
