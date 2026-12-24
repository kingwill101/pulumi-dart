// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string_response.dart';

/// SSIS package execution credential.
class const SSISExecutionCredentialResponse({
  /// Domain for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> domain,

  /// Password for windows authentication.
  required final pulumi.Input<SecureStringResponse> password,

  /// UseName for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'password':
          pulumi.Input.mapInputValue<
            SecureStringResponse,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], (value) => value),
      password: pulumi.decodeObjectInput(
        map['password'],
        SecureStringResponse.fromMap,
      ),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
    );
  }
}
