// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_list_action_response.dart';
import 'access_control_list_match_condition_response.dart';

/// Defines the match configuration that are supported to filter the traffic.
class const AccessControlListMatchConfigurationResponse({
  /// List of actions that need to be performed for the matched conditions.
  final pulumi.Input<List<AccessControlListActionResponse>?>? actions,

  /// Type of IP Address. IPv4 or IPv6
  final pulumi.Input<String?>? ipAddressType,

  /// List of the match conditions.
  final pulumi.Input<List<AccessControlListMatchConditionResponse>?>?
  matchConditions,

  /// The name of the match configuration.
  final pulumi.Input<String?>? matchConfigurationName,

  /// Sequence Number of the match configuration.
  final pulumi.Input<double?>? sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlListActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlListActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddressType': ?ipAddressType,
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlListMatchConditionResponse>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlListMatchConditionResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          AccessControlListActionResponse.fromMap,
        ),
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessControlListMatchConditionResponse.fromMap,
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
