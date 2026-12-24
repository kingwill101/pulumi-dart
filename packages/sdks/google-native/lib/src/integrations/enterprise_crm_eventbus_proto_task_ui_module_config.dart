// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_task_ui_module_config_module_id.dart';

/// Task author would use this type to configure a config module.
class const EnterpriseCrmEventbusProtoTaskUiModuleConfig({
  /// ID of the config module.
  final pulumi.Input<EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId?>?
  moduleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moduleId':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId,
            String
          >(moduleId, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moduleId: pulumi.decodeEnumOptionalInput(
        map['moduleId'],
        EnterpriseCrmEventbusProtoTaskUiModuleConfigModuleId.fromValue,
      ),
    );
  }
}
