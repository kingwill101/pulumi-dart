// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unencrypted_credentials_response.dart';

/// Result data returned by listJobCredentials.
class const ListJobCredentialsResult({
  /// Link for the next set of unencrypted credentials.
  final String? nextLink,

  /// List of unencrypted credentials.
  final List<UnencryptedCredentialsResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UnencryptedCredentialsResponse,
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
          UnencryptedCredentialsResponse.fromMap,
        ),
      ),
    );
  }
}
