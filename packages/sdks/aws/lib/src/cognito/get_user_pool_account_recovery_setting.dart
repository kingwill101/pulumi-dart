// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_account_recovery_setting_recovery_mechanism.dart';

class const GetUserPoolAccountRecoverySetting({
  required final pulumi.Input<
    List<GetUserPoolAccountRecoverySettingRecoveryMechanism>
  >
  recoveryMechanisms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recoveryMechanisms':
          pulumi.Input.mapInputValue<
            List<GetUserPoolAccountRecoverySettingRecoveryMechanism>,
            List<Map<String, dynamic>>
          >(
            recoveryMechanisms,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolAccountRecoverySettingRecoveryMechanism,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recoveryMechanisms: pulumi.decodeInput(
        map['recoveryMechanisms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolAccountRecoverySettingRecoveryMechanism.fromMap,
        ),
      ),
    );
  }
}
