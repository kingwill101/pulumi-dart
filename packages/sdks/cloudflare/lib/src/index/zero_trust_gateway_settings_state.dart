// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_settings_settings.dart';

/// Input properties used for looking up and filtering ZeroTrustGatewaySettings resources.
class const ZeroTrustGatewaySettingsState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Specify account settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettings?>? settings,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ZeroTrustGatewaySettingsSettings.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
