// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSIS access credential.
class const SSISAccessCredentialResponse({
  /// Domain for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> domain,

  /// Password for windows authentication.
  required final pulumi.Input<dynamic> password,

  /// UseName for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'password': password,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], (value) => value),
      password: pulumi.decodeInput(map['password'], (value) => value),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
    );
  }
}
