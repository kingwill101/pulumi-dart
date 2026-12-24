// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_list_action.dart';
import 'access_control_list_match_condition.dart';

/// Defines the match configuration that are supported to filter the traffic.
class const AccessControlListMatchConfiguration({
  /// List of actions that need to be performed for the matched conditions.
  final pulumi.Input<List<AccessControlListAction>?>? actions,

  /// Type of IP Address. IPv4 or IPv6
  final pulumi.Input<dynamic>? ipAddressType,

  /// List of the match conditions.
  final pulumi.Input<List<AccessControlListMatchCondition>?>? matchConditions,

  /// The name of the match configuration.
  final pulumi.Input<String?>? matchConfigurationName,

  /// Sequence Number of the match configuration.
  final pulumi.Input<double?>? sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlListAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlListAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddressType': ?ipAddressType,
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlListMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlListMatchCondition,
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
        (value) =>
            pulumi.decodeObjectList(value, AccessControlListAction.fromMap),
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        (value) => value,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessControlListMatchCondition.fromMap,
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
