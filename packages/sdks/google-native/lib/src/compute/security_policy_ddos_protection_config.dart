// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_ddos_protection_config_ddos_protection.dart';

class const SecurityPolicyDdosProtectionConfig({
  final pulumi.Input<SecurityPolicyDdosProtectionConfigDdosProtection?>?
  ddosProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosProtection':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyDdosProtectionConfigDdosProtection,
            String
          >(ddosProtection, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtection: pulumi.decodeEnumOptionalInput(
        map['ddosProtection'],
        SecurityPolicyDdosProtectionConfigDdosProtection.fromValue,
      ),
    );
  }
}
