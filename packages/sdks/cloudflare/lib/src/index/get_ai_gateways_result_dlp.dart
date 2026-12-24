// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateways_result_dlp_policy.dart';

class const GetAiGatewaysResultDlp({
  /// Available values: "BLOCK", "FLAG".
  required final pulumi.Input<String> action,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<List<GetAiGatewaysResultDlpPolicy>> policies,
  required final pulumi.Input<List<String>> profiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': enabled,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetAiGatewaysResultDlpPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiGatewaysResultDlpPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profiles': profiles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiGatewaysResultDlpPolicy.fromMap,
        ),
      ),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
