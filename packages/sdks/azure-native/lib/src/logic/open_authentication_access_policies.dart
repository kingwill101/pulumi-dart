// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_authentication_access_policy.dart';

/// AuthenticationPolicy of type Open.
class const OpenAuthenticationAccessPolicies({
  /// Open authentication policies.
  final pulumi.Input<Map<String, OpenAuthenticationAccessPolicy>?>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, OpenAuthenticationAccessPolicy>,
            Map<String, Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeMapValues<
                  OpenAuthenticationAccessPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectMap(
          value,
          OpenAuthenticationAccessPolicy.fromMap,
        ),
      ),
    );
  }
}
