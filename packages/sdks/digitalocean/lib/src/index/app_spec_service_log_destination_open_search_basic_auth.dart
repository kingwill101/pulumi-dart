// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AppSpecServiceLogDestinationOpenSearchBasicAuth {
  /// Password for basic authentication. This value is stored in state; use `passwordWo` to avoid that.
  final pulumi.Input<String?>? password;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for basic authentication as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? passwordWo;
  /// Version of `passwordWo`. Required with it; change this value to send a new value.
  final pulumi.Input<int?>? passwordWoVersion;
  /// user for basic authentication.
  final pulumi.Input<String?>? user;

  /// Creates a new [AppSpecServiceLogDestinationOpenSearchBasicAuth].
  /// [password] Password for basic authentication. This value is stored in state; use `passwordWo` to avoid that.
  /// [passwordWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [passwordWoVersion] Version of `passwordWo`. Required with it; change this value to send a new value.
  /// [user] user for basic authentication.
  const AppSpecServiceLogDestinationOpenSearchBasicAuth({
    this.password,
    this.passwordWo,
    this.passwordWoVersion,
    this.user,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'user': ?user,
    };
  }

  factory AppSpecServiceLogDestinationOpenSearchBasicAuth.fromMap(Map<String, dynamic> map) {
    return AppSpecServiceLogDestinationOpenSearchBasicAuth(
      password: (() { final guardedValue = map['password']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      passwordWo: (() { final guardedValue = map['passwordWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      passwordWoVersion: (() { final guardedValue = map['passwordWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      user: (() { final guardedValue = map['user']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
