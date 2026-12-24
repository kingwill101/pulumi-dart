// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwt.dart';

/// [Deprecated] Configuration for the origin authentication method. Configuration for the origin authentication method.
class const OriginAuthenticationMethod({final pulumi.Input<Jwt?>? jwt}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jwt': ?pulumi.Input.mapOptionalInputValue<Jwt, Map<String, dynamic>>(
        jwt,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(jwt: pulumi.decodeOptionalObjectInput(map['jwt'], Jwt.fromMap));
  }
}
