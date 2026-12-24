// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_settings_settings.dart';

/// {@template pulumi_index_zero_trust_gateway_settings_zero_trust_gateway_settings_args_doc}
/// The set of arguments for ZeroTrustGatewaySettings.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_gateway_settings_zero_trust_gateway_settings_args_doc}
class const ZeroTrustGatewaySettingsArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Specify account settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ZeroTrustGatewaySettingsSettings.fromMap,
      ),
    );
  }
}
