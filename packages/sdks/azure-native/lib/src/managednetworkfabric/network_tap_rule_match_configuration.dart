// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_tap_rule_action.dart';
import 'network_tap_rule_match_condition.dart';

/// Defines the match configuration that are supported to filter the traffic.
class const NetworkTapRuleMatchConfiguration({
  /// List of actions that need to be performed for the matched conditions.
  final pulumi.Input<List<NetworkTapRuleAction>?>? actions,

  /// Type of IP Address. IPv4 or IPv6
  final pulumi.Input<dynamic>? ipAddressType,

  /// List of the match conditions.
  final pulumi.Input<List<NetworkTapRuleMatchCondition>?>? matchConditions,

  /// The name of the match configuration.
  final pulumi.Input<String?>? matchConfigurationName,

  /// Sequence Number of the match configuration..
  final pulumi.Input<double?>? sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkTapRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkTapRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddressType': ?ipAddressType,
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkTapRuleMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkTapRuleMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchConfigurationName': ?matchConfigurationName,
      'sequenceNumber': ?sequenceNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, NetworkTapRuleAction.fromMap),
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        (value) => value,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkTapRuleMatchCondition.fromMap,
        ),
      ),
      matchConfigurationName: pulumi.decodeOptionalInput(
        map['matchConfigurationName'],
        pulumi.decodeString,
      ),
      sequenceNumber: pulumi.decodeOptionalInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
    );
  }
}
