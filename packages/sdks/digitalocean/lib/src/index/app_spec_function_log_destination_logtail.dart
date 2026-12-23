// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AppSpecFunctionLogDestinationLogtail {
  /// Logtail token. Stored in the Terraform state; use `tokenWo` to avoid that. One of `token` or `tokenWo` is required.
  final pulumi.Input<String?>? token;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Logtail token, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `tokenWoVersion`. Conflicts with `token`.
  final pulumi.Input<String?>? tokenWo;
  /// An integer version of `tokenWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? tokenWoVersion;

  /// Creates a new [AppSpecFunctionLogDestinationLogtail].
  /// [token] Logtail token. Stored in the Terraform state; use `tokenWo` to avoid that. One of `token` or `tokenWo` is required.
  /// [tokenWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [tokenWoVersion] An integer version of `tokenWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  const AppSpecFunctionLogDestinationLogtail({
    this.token,
    this.tokenWo,
    this.tokenWoVersion,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': ?token,
      'tokenWo': ?tokenWo,
      'tokenWoVersion': ?tokenWoVersion,
    };
  }

  factory AppSpecFunctionLogDestinationLogtail.fromMap(Map<String, dynamic> map) {
    return AppSpecFunctionLogDestinationLogtail(
      token: (() { final guardedValue = map['token']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tokenWo: (() { final guardedValue = map['tokenWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tokenWoVersion: (() { final guardedValue = map['tokenWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
