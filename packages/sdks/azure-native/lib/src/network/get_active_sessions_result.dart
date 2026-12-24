// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_active_session_response.dart';

/// Result data returned by getActiveSessions.
class const GetActiveSessionsResult({
  /// The URL to get the next set of results.
  final String? nextLink,

  /// List of active sessions on the bastion.
  final List<BastionActiveSessionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BastionActiveSessionResponse,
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
          BastionActiveSessionResponse.fromMap,
        ),
      ),
    );
  }
}
