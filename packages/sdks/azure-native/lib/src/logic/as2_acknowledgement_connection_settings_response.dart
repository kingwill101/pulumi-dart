// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement acknowledgement connection settings.
class const AS2AcknowledgementConnectionSettingsResponse({
  /// Indicates whether to ignore mismatch in certificate name.
  required final pulumi.Input<bool> ignoreCertificateNameMismatch,

  /// Indicates whether to keep the connection alive.
  required final pulumi.Input<bool> keepHttpConnectionAlive,

  /// Indicates whether to support HTTP status code 'CONTINUE'.
  required final pulumi.Input<bool> supportHttpStatusCodeContinue,

  /// Indicates whether to unfold the HTTP headers.
  required final pulumi.Input<bool> unfoldHttpHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreCertificateNameMismatch': ignoreCertificateNameMismatch,
      'keepHttpConnectionAlive': keepHttpConnectionAlive,
      'supportHttpStatusCodeContinue': supportHttpStatusCodeContinue,
      'unfoldHttpHeaders': unfoldHttpHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreCertificateNameMismatch: pulumi.decodeInput(
        map['ignoreCertificateNameMismatch'],
        pulumi.decodeBool,
      ),
      keepHttpConnectionAlive: pulumi.decodeInput(
        map['keepHttpConnectionAlive'],
        pulumi.decodeBool,
      ),
      supportHttpStatusCodeContinue: pulumi.decodeInput(
        map['supportHttpStatusCodeContinue'],
        pulumi.decodeBool,
      ),
      unfoldHttpHeaders: pulumi.decodeInput(
        map['unfoldHttpHeaders'],
        pulumi.decodeBool,
      ),
    );
  }
}
