// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_settings_payload_logging.dart';

/// Result data returned by getZeroTrustDlpSettings.
class const GetZeroTrustDlpSettingsResult({
  final String? accountId,

  /// Whether AI context analysis is enabled at the account level.
  final bool? aiContextAnalysis,

  /// The ID of this resource.
  final String? id,

  /// Whether OCR is enabled at the account level.
  final bool? ocr,
  final GetZeroTrustDlpSettingsPayloadLogging? payloadLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiContextAnalysis': ?aiContextAnalysis,
      'id': ?id,
      'ocr': ?ocr,
      'payloadLogging': ?payloadLogging?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      aiContextAnalysis: pulumi.decodeOptional(
        map['aiContextAnalysis'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ocr: pulumi.decodeOptional(map['ocr'], pulumi.decodeBool),
      payloadLogging: pulumi.decodeNullableObject(
        map['payloadLogging'],
        GetZeroTrustDlpSettingsPayloadLogging.fromMap,
      ),
    );
  }
}
