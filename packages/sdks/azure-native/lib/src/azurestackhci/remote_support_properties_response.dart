// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'per_node_remote_support_session_response.dart';
import 'remote_support_node_settings_response.dart';

/// Remote Support properties of the cluster.
class const RemoteSupportPropertiesResponse({
  /// Remote Support Access Level
  required final pulumi.Input<String> accessLevel,

  /// Expiration DateTimeStamp when Remote Support Access will be expired
  required final pulumi.Input<String> expirationTimeStamp,
  required final pulumi.Input<List<RemoteSupportNodeSettingsResponse>>
  remoteSupportNodeSettings,
  required final pulumi.Input<List<PerNodeRemoteSupportSessionResponse>>
  remoteSupportSessionDetails,

  /// Remote Support Type for cluster
  required final pulumi.Input<String> remoteSupportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': accessLevel,
      'expirationTimeStamp': expirationTimeStamp,
      'remoteSupportNodeSettings':
          pulumi.Input.mapInputValue<
            List<RemoteSupportNodeSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            remoteSupportNodeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteSupportNodeSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteSupportSessionDetails':
          pulumi.Input.mapInputValue<
            List<PerNodeRemoteSupportSessionResponse>,
            List<Map<String, dynamic>>
          >(
            remoteSupportSessionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  PerNodeRemoteSupportSessionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteSupportType': remoteSupportType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeInput(map['accessLevel'], pulumi.decodeString),
      expirationTimeStamp: pulumi.decodeInput(
        map['expirationTimeStamp'],
        pulumi.decodeString,
      ),
      remoteSupportNodeSettings: pulumi.decodeInput(
        map['remoteSupportNodeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteSupportNodeSettingsResponse.fromMap,
        ),
      ),
      remoteSupportSessionDetails: pulumi.decodeInput(
        map['remoteSupportSessionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          PerNodeRemoteSupportSessionResponse.fromMap,
        ),
      ),
      remoteSupportType: pulumi.decodeInput(
        map['remoteSupportType'],
        pulumi.decodeString,
      ),
    );
  }
}
