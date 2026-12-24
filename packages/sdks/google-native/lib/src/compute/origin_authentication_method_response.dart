// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwt_response.dart';

/// [Deprecated] Configuration for the origin authentication method. Configuration for the origin authentication method.
class const OriginAuthenticationMethodResponse({
  required final pulumi.Input<JwtResponse> jwt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jwt': pulumi.Input.mapInputValue<JwtResponse, Map<String, dynamic>>(
        jwt,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(jwt: pulumi.decodeObjectInput(map['jwt'], JwtResponse.fromMap));
  }
}
