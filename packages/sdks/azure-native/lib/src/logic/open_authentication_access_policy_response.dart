// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_authentication_policy_claim_response.dart';

/// Open authentication access policy defined by user.
class const OpenAuthenticationAccessPolicyResponse({
  /// The access policy claims.
  final pulumi.Input<List<OpenAuthenticationPolicyClaimResponse>?>? claims,

  /// Type of provider for OAuth.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenAuthenticationPolicyClaimResponse>,
            List<Map<String, dynamic>>
          >(
            claims,
            (value) =>
                pulumi.Input.encodeList<
                  OpenAuthenticationPolicyClaimResponse,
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
          OpenAuthenticationPolicyClaimResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
