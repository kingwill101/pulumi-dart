// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_config_remote_config_version_update_user.dart';

class const RemoteConfigRemoteConfigVersion({
  /// (Output)
  /// `True` if this Remote Config template was published before
  /// version history was supported.
  final pulumi.Input<bool?>? isLegacy,

  /// (Output)
  /// Only present if this version is the result of a rollback, and
  /// will be the version number of the Remote Config template that was
  /// rolled-back to.
  final pulumi.Input<String?>? rollbackSource,

  /// (Output)
  /// Where the update action originated.
  /// For possible values, see the [API docs](https://firebase.google.com/docs/reference/remote-config/rest/v1/Version#remoteconfigupdateorigin).
  final pulumi.Input<String?>? updateOrigin,

  /// (Output)
  /// When the Remote Config template was written to the Remote
  /// Config server.
  final pulumi.Input<String?>? updateTime,

  /// (Output)
  /// What type of update was made.
  /// For possible values, see the [API docs](https://firebase.google.com/docs/reference/remote-config/rest/v1/Version#remoteconfigupdatetype).
  final pulumi.Input<String?>? updateType,

  /// (Output)
  /// All the fields associated with the person/service account that wrote a
  /// Remote Config template.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigVersionUpdateUser>?>?
  updateUsers,

  /// (Output)
  /// The version number of the version's corresponding
  /// Remote Config template.
  final pulumi.Input<String?>? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isLegacy': ?isLegacy,
      'rollbackSource': ?rollbackSource,
      'updateOrigin': ?updateOrigin,
      'updateTime': ?updateTime,
      'updateType': ?updateType,
      'updateUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigVersionUpdateUser>,
            List<Map<String, dynamic>>
          >(
            updateUsers,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigVersionUpdateUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isLegacy: pulumi.decodeOptionalInput(map['isLegacy'], pulumi.decodeBool),
      rollbackSource: pulumi.decodeOptionalInput(
        map['rollbackSource'],
        pulumi.decodeString,
      ),
      updateOrigin: pulumi.decodeOptionalInput(
        map['updateOrigin'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      updateType: pulumi.decodeOptionalInput(
        map['updateType'],
        pulumi.decodeString,
      ),
      updateUsers: pulumi.decodeOptionalInput(
        map['updateUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigVersionUpdateUser.fromMap,
        ),
      ),
      versionNumber: pulumi.decodeOptionalInput(
        map['versionNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
