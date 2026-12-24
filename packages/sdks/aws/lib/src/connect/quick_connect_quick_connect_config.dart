// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quick_connect_quick_connect_config_phone_config.dart';
import 'quick_connect_quick_connect_config_queue_config.dart';
import 'quick_connect_quick_connect_config_user_config.dart';

class const QuickConnectQuickConnectConfig({
  /// Specifies the phone configuration of the Quick Connect. This is required only if `quickConnectType` is `PHONE_NUMBER`. The `phoneConfig` block is documented below.
  final pulumi.Input<List<QuickConnectQuickConnectConfigPhoneConfig>?>?
  phoneConfigs,

  /// Specifies the queue configuration of the Quick Connect. This is required only if `quickConnectType` is `QUEUE`. The `queueConfig` block is documented below.
  final pulumi.Input<List<QuickConnectQuickConnectConfigQueueConfig>?>?
  queueConfigs,

  /// Specifies the configuration type of the quick connect. valid values are `PHONE_NUMBER`, `QUEUE`, `USER`.
  required final pulumi.Input<String> quickConnectType,

  /// Specifies the user configuration of the Quick Connect. This is required only if `quickConnectType` is `USER`. The `userConfig` block is documented below.
  final pulumi.Input<List<QuickConnectQuickConnectConfigUserConfig>?>?
  userConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phoneConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<QuickConnectQuickConnectConfigPhoneConfig>,
            List<Map<String, dynamic>>
          >(
            phoneConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  QuickConnectQuickConnectConfigPhoneConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queueConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<QuickConnectQuickConnectConfigQueueConfig>,
            List<Map<String, dynamic>>
          >(
            queueConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  QuickConnectQuickConnectConfigQueueConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quickConnectType': quickConnectType,
      'userConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<QuickConnectQuickConnectConfigUserConfig>,
            List<Map<String, dynamic>>
          >(
            userConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  QuickConnectQuickConnectConfigUserConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phoneConfigs: pulumi.decodeOptionalInput(
        map['phoneConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          QuickConnectQuickConnectConfigPhoneConfig.fromMap,
        ),
      ),
      queueConfigs: pulumi.decodeOptionalInput(
        map['queueConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          QuickConnectQuickConnectConfigQueueConfig.fromMap,
        ),
      ),
      quickConnectType: pulumi.decodeInput(
        map['quickConnectType'],
        pulumi.decodeString,
      ),
      userConfigs: pulumi.decodeOptionalInput(
        map['userConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          QuickConnectQuickConnectConfigUserConfig.fromMap,
        ),
      ),
    );
  }
}
