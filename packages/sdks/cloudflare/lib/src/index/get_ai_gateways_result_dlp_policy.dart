// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewaysResultDlpPolicy({
  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> action,
  required final pulumi.Input<List<String>> checks,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<List<String>> profiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'checks': checks,
      'enabled': enabled,
      'id': id,
      'profiles': profiles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      checks: pulumi.decodeInput(
        map['checks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
