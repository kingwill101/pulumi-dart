// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_authentication_policy_claim.dart';

/// Open authentication access policy defined by user.
class const OpenAuthenticationAccessPolicy({
  /// The access policy claims.
  final pulumi.Input<List<OpenAuthenticationPolicyClaim>?>? claims,

  /// Type of provider for OAuth.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenAuthenticationPolicyClaim>,
            List<Map<String, dynamic>>
          >(
            claims,
            (value) =>
                pulumi.Input.encodeList<
                  OpenAuthenticationPolicyClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalInput(
        map['claims'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenAuthenticationPolicyClaim.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
