// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_device_group_allow_rule.dart';
import 'security_device_group_range_rule.dart';

/// {@template pulumi_iot_security_device_group_security_device_group_args_doc}
/// The set of arguments for SecurityDeviceGroup.
/// {@endtemplate}
/// {@macro pulumi_iot_security_device_group_security_device_group_args_doc}
class const SecurityDeviceGroupArgs({
  /// an `allowRule` blocks as defined below.
  final pulumi.Input<SecurityDeviceGroupAllowRule?>? allowRule,

  /// The ID of the IoT Hub which to link the Security Device Group to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubId,

  /// Specifies the name of the Device Security Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `rangeRule` blocks as defined below.
  final pulumi.Input<List<SecurityDeviceGroupRangeRule>?>? rangeRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowRule':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityDeviceGroupAllowRule,
            Map<String, dynamic>
          >(allowRule, (value) => value.toMap()),
      'iothubId': iothubId,
      'name': ?name,
      'rangeRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityDeviceGroupRangeRule>,
            List<Map<String, dynamic>>
          >(
            rangeRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityDeviceGroupRangeRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowRule: pulumi.decodeOptionalObjectInput(
        map['allowRule'],
        SecurityDeviceGroupAllowRule.fromMap,
      ),
      iothubId: pulumi.decodeInput(map['iothubId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rangeRules: pulumi.decodeOptionalInput(
        map['rangeRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityDeviceGroupRangeRule.fromMap,
        ),
      ),
    );
  }
}
