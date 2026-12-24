// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_settings_payload_logging.dart';

/// {@template pulumi_index_zero_trust_dlp_settings_zero_trust_dlp_settings_args_doc}
/// The set of arguments for ZeroTrustDlpSettings.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_settings_zero_trust_dlp_settings_args_doc}
class const ZeroTrustDlpSettingsArgs({
  required final pulumi.Input<String> accountId,

  /// Whether AI context analysis is enabled at the account level.
  final pulumi.Input<bool?>? aiContextAnalysis,

  /// Whether OCR is enabled at the account level.
  final pulumi.Input<bool?>? ocr,

  /// Request model for payload log settings within the DLP settings endpoint.
  /// Unlike the legacy endpoint, null and missing are treated identically here
  /// (both mean "not provided" for PATCH, "reset to default" for PUT).
  final pulumi.Input<ZeroTrustDlpSettingsPayloadLogging?>? payloadLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'aiContextAnalysis': ?aiContextAnalysis,
      'ocr': ?ocr,
      'payloadLogging':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpSettingsPayloadLogging,
            Map<String, dynamic>
          >(payloadLogging, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      aiContextAnalysis: pulumi.decodeOptionalInput(
        map['aiContextAnalysis'],
        pulumi.decodeBool,
      ),
      ocr: pulumi.decodeOptionalInput(map['ocr'], pulumi.decodeBool),
      payloadLogging: pulumi.decodeOptionalObjectInput(
        map['payloadLogging'],
        ZeroTrustDlpSettingsPayloadLogging.fromMap,
      ),
    );
  }
}
