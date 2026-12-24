// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workload_identity_pool_jwks_key.dart';

/// Result data returned by getWorkloadIdentityPoolJwks.
class const GetWorkloadIdentityPoolJwksResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The raw JSON string representation of the JWKS response.
  final String? jwksJson,

  /// The list of public keys in the JSON Web Key Set. Structure is documented below.
  final List<GetWorkloadIdentityPoolJwksKey>? keys,
  final String? resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'jwksJson': ?jwksJson,
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkloadIdentityPoolJwksKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceName': ?resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jwksJson: pulumi.decodeOptional(map['jwksJson'], pulumi.decodeString),
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolJwksKey.fromMap,
        ),
      ),
      resourceName: pulumi.decodeOptional(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
