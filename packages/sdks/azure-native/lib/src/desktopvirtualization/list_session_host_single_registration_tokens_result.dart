// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_token_minimal_response.dart';

/// Result data returned by listSessionHostSingleRegistrationTokens.
class const ListSessionHostSingleRegistrationTokensResult({
  /// Link to the next page of results.
  final String? nextLink,

  /// List of RegistrationToken definitions.
  final List<RegistrationTokenMinimalResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RegistrationTokenMinimalResponse,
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
          RegistrationTokenMinimalResponse.fromMap,
        ),
      ),
    );
  }
}
