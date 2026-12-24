// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNfsAccessPointAccessPolicy({
  required final pulumi.Input<int> anongid,
  required final pulumi.Input<int> anonuid,
  required final pulumi.Input<bool> identityEnforcementEnabled,
  required final pulumi.Input<List<String>> protocols,
  required final pulumi.Input<String> squashConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anongid': anongid,
      'anonuid': anonuid,
      'identityEnforcementEnabled': identityEnforcementEnabled,
      'protocols': protocols,
      'squashConfig': squashConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anongid: pulumi.decodeInput(map['anongid'], pulumi.decodeInt),
      anonuid: pulumi.decodeInput(map['anonuid'], pulumi.decodeInt),
      identityEnforcementEnabled: pulumi.decodeInput(
        map['identityEnforcementEnabled'],
        pulumi.decodeBool,
      ),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      squashConfig: pulumi.decodeInput(
        map['squashConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
