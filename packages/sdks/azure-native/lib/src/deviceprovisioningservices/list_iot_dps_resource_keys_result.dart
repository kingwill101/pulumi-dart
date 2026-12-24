// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_access_signature_authorization_rule_access_rights_description_response.dart';

/// Result data returned by listIotDpsResourceKeys.
class const ListIotDpsResourceKeysResult({
  /// The next link.
  final String? nextLink,

  /// The list of shared access policies.
  final List<
    SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse
              .fromMap,
        ),
      ),
    );
  }
}
