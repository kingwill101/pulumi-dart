// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_ip_community_properties_response.dart';
import 'action_ip_extended_community_properties_response.dart';

/// Route policy action properties.
class const StatementActionPropertiesResponse({
  /// Action type. Example: Permit | Deny | Continue.
  required final pulumi.Input<String> actionType,

  /// IP Community Properties.
  final pulumi.Input<ActionIpCommunityPropertiesResponse?>?
  ipCommunityProperties,

  /// IP Extended Community Properties.
  final pulumi.Input<ActionIpExtendedCommunityPropertiesResponse?>?
  ipExtendedCommunityProperties,

  /// Local Preference of the route policy.
  final pulumi.Input<double?>? localPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'ipCommunityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActionIpCommunityPropertiesResponse,
            Map<String, dynamic>
          >(ipCommunityProperties, (value) => value.toMap()),
      'ipExtendedCommunityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActionIpExtendedCommunityPropertiesResponse,
            Map<String, dynamic>
          >(ipExtendedCommunityProperties, (value) => value.toMap()),
      'localPreference': ?localPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      ipCommunityProperties: pulumi.decodeOptionalObjectInput(
        map['ipCommunityProperties'],
        ActionIpCommunityPropertiesResponse.fromMap,
      ),
      ipExtendedCommunityProperties: pulumi.decodeOptionalObjectInput(
        map['ipExtendedCommunityProperties'],
        ActionIpExtendedCommunityPropertiesResponse.fromMap,
      ),
      localPreference: pulumi.decodeOptionalInput(
        map['localPreference'],
        pulumi.decodeNumber,
      ),
    );
  }
}
