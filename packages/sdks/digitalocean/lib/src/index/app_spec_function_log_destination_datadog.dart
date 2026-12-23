// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AppSpecFunctionLogDestinationDatadog {
  /// Datadog API key. Stored in the Terraform state; use `apiKeyWo` to avoid that. One of `apiKey` or `apiKeyWo` is required.
  final pulumi.Input<String?>? apiKey;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Datadog API key, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `apiKeyWoVersion`. Conflicts with `apiKey`.
  final pulumi.Input<String?>? apiKeyWo;
  /// An integer version of `apiKeyWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? apiKeyWoVersion;
  /// Datadog HTTP log intake endpoint.
  final pulumi.Input<String?>? endpoint;

  /// Creates a new [AppSpecFunctionLogDestinationDatadog].
  /// [apiKey] Datadog API key. Stored in the Terraform state; use `apiKeyWo` to avoid that. One of `apiKey` or `apiKeyWo` is required.
  /// [apiKeyWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [apiKeyWoVersion] An integer version of `apiKeyWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  /// [endpoint] Datadog HTTP log intake endpoint.
  const AppSpecFunctionLogDestinationDatadog({
    this.apiKey,
    this.apiKeyWo,
    this.apiKeyWoVersion,
    this.endpoint,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'endpoint': ?endpoint,
    };
  }

  factory AppSpecFunctionLogDestinationDatadog.fromMap(Map<String, dynamic> map) {
    return AppSpecFunctionLogDestinationDatadog(
      apiKey: (() { final guardedValue = map['apiKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      apiKeyWo: (() { final guardedValue = map['apiKeyWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      apiKeyWoVersion: (() { final guardedValue = map['apiKeyWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      endpoint: (() { final guardedValue = map['endpoint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
