// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_token_response.dart';

/// Result data returned by listApplicationTokens.
class const ListApplicationTokensResult({
  /// The array of managed identity tokens.
  final List<ManagedIdentityTokenResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedIdentityTokenResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedIdentityTokenResponse.fromMap,
        ),
      ),
    );
  }
}
