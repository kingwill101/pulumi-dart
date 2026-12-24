// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecFunctionLogDestinationOpenSearchBasicAuth({
  /// Password for basic authentication. This value is stored in state; use `passwordWo` to avoid that.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for basic authentication as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? passwordWo,

  /// Version of `passwordWo`. Required with it; change this value to send a new value.
  final pulumi.Input<int?>? passwordWoVersion,

  /// user for basic authentication.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
