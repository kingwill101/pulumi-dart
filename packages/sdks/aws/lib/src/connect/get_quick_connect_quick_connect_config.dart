// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_quick_connect_quick_connect_config_phone_config.dart';
import 'get_quick_connect_quick_connect_config_queue_config.dart';
import 'get_quick_connect_quick_connect_config_user_config.dart';

class const GetQuickConnectQuickConnectConfig({
  /// Phone configuration of the Quick Connect. This is returned only if `quickConnectType` is `PHONE_NUMBER`. The `phoneConfig` block is documented below.
  required final pulumi.Input<
    List<GetQuickConnectQuickConnectConfigPhoneConfig>
  >
  phoneConfigs,

  /// Queue configuration of the Quick Connect. This is returned only if `quickConnectType` is `QUEUE`. The `queueConfig` block is documented below.
  required final pulumi.Input<
    List<GetQuickConnectQuickConnectConfigQueueConfig>
  >
  queueConfigs,

  /// Configuration type of the Quick Connect. Valid values are `PHONE_NUMBER`, `QUEUE`, `USER`.
  required final pulumi.Input<String> quickConnectType,

  /// User configuration of the Quick Connect. This is returned only if `quickConnectType` is `USER`. The `userConfig` block is documented below.
  required final pulumi.Input<List<GetQuickConnectQuickConnectConfigUserConfig>>
  userConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phoneConfigs':
          pulumi.Input.mapInputValue<
            List<GetQuickConnectQuickConnectConfigPhoneConfig>,
            List<Map<String, dynamic>>
          >(
            phoneConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetQuickConnectQuickConnectConfigPhoneConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queueConfigs':
          pulumi.Input.mapInputValue<
            List<GetQuickConnectQuickConnectConfigQueueConfig>,
            List<Map<String, dynamic>>
          >(
            queueConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetQuickConnectQuickConnectConfigQueueConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quickConnectType': quickConnectType,
      'userConfigs':
          pulumi.Input.mapInputValue<
            List<GetQuickConnectQuickConnectConfigUserConfig>,
            List<Map<String, dynamic>>
          >(
            userConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetQuickConnectQuickConnectConfigUserConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phoneConfigs: pulumi.decodeInput(
        map['phoneConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuickConnectQuickConnectConfigPhoneConfig.fromMap,
        ),
      ),
      queueConfigs: pulumi.decodeInput(
        map['queueConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuickConnectQuickConnectConfigQueueConfig.fromMap,
        ),
      ),
      quickConnectType: pulumi.decodeInput(
        map['quickConnectType'],
        pulumi.decodeString,
      ),
      userConfigs: pulumi.decodeInput(
        map['userConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuickConnectQuickConnectConfigUserConfig.fromMap,
        ),
      ),
    );
  }
}
