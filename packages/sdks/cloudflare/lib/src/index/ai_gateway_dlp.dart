// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dlp_policy.dart';

class const AiGatewayDlp({
  /// Available values: "BLOCK", "FLAG".
  final pulumi.Input<String?>? action,
  required final pulumi.Input<bool> enabled,
  final pulumi.Input<List<AiGatewayDlpPolicy>?>? policies,
  final pulumi.Input<List<String>?>? profiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabled': enabled,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiGatewayDlpPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  AiGatewayDlpPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profiles': ?profiles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, AiGatewayDlpPolicy.fromMap),
      ),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
