// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_ip_community_properties.dart';
import 'action_ip_extended_community_properties.dart';

/// Route policy action properties.
class const StatementActionProperties({
  /// Action type. Example: Permit | Deny | Continue.
  required final pulumi.Input<dynamic> actionType,

  /// IP Community Properties.
  final pulumi.Input<ActionIpCommunityProperties?>? ipCommunityProperties,

  /// IP Extended Community Properties.
  final pulumi.Input<ActionIpExtendedCommunityProperties?>?
  ipExtendedCommunityProperties,

  /// Local Preference of the route policy.
  final pulumi.Input<double?>? localPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'ipCommunityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActionIpCommunityProperties,
            Map<String, dynamic>
          >(ipCommunityProperties, (value) => value.toMap()),
      'ipExtendedCommunityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActionIpExtendedCommunityProperties,
            Map<String, dynamic>
          >(ipExtendedCommunityProperties, (value) => value.toMap()),
      'localPreference': ?localPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], (value) => value),
      ipCommunityProperties: pulumi.decodeOptionalObjectInput(
        map['ipCommunityProperties'],
        ActionIpCommunityProperties.fromMap,
      ),
      ipExtendedCommunityProperties: pulumi.decodeOptionalObjectInput(
        map['ipExtendedCommunityProperties'],
        ActionIpExtendedCommunityProperties.fromMap,
      ),
      localPreference: pulumi.decodeOptionalInput(
        map['localPreference'],
        pulumi.decodeNumber,
      ),
    );
  }
}
