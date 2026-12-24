// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'radius_auth_server_response.dart';

/// Result data returned by listVpnServerConfigurationRadiusSecrets.
class const ListVpnServerConfigurationRadiusSecretsResult({
  /// URL to get the next set of operation list results if there are any.
  final String? nextLink,

  /// List of Radius servers with respective radius secrets.
  final List<RadiusAuthServerResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RadiusAuthServerResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, RadiusAuthServerResponse.fromMap),
      ),
    );
  }
}
