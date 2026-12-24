// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_settings_settings.dart';

/// Result data returned by getZeroTrustGatewaySettings.
class const GetZeroTrustGatewaySettingsResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,
  final String? createdAt,

  /// Specify the Cloudflare account identifier.
  final String? id,

  /// Specify account settings.
  final GetZeroTrustGatewaySettingsSettings? settings,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'id': ?id,
      'settings': ?settings?.toMap(),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        GetZeroTrustGatewaySettingsSettings.fromMap,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
