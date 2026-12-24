// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_ddos_protection_config_ddos_protection_compute_v1.dart';

class const SecurityPolicyDdosProtectionConfigComputeV1({
  final pulumi.Input<
    SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1?
  >?
  ddosProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosProtection':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1,
            String
          >(ddosProtection, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtection: pulumi.decodeEnumOptionalInput(
        map['ddosProtection'],
        SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1.fromValue,
      ),
    );
  }
}
