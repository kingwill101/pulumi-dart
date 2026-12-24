// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_pool_account_recovery_setting_recovery_mechanism.dart';

class const UserPoolAccountRecoverySetting({
  /// List of Account Recovery Options of the following structure:
  final pulumi.Input<List<UserPoolAccountRecoverySettingRecoveryMechanism>?>?
  recoveryMechanisms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recoveryMechanisms':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPoolAccountRecoverySettingRecoveryMechanism>,
            List<Map<String, dynamic>>
          >(
            recoveryMechanisms,
            (value) =>
                pulumi.Input.encodeList<
                  UserPoolAccountRecoverySettingRecoveryMechanism,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recoveryMechanisms: pulumi.decodeOptionalInput(
        map['recoveryMechanisms'],
        (value) => pulumi.decodeObjectList(
          value,
          UserPoolAccountRecoverySettingRecoveryMechanism.fromMap,
        ),
      ),
    );
  }
}
