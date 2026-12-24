// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The lab user list management profile.
class const RosterProfileResponse({
  /// The AAD group ID which this lab roster is populated from. Having this set enables AAD sync mode.
  final pulumi.Input<String?>? activeDirectoryGroupId,

  /// The base URI identifying the lms instance.
  final pulumi.Input<String?>? lmsInstance,

  /// The unique id of the azure lab services tool in the lms.
  final pulumi.Input<String?>? ltiClientId,

  /// The unique context identifier for the lab in the lms.
  final pulumi.Input<String?>? ltiContextId,

  /// The uri of the names and roles service endpoint on the lms for the class attached to this lab.
  final pulumi.Input<String?>? ltiRosterEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryGroupId': ?activeDirectoryGroupId,
      'lmsInstance': ?lmsInstance,
      'ltiClientId': ?ltiClientId,
      'ltiContextId': ?ltiContextId,
      'ltiRosterEndpoint': ?ltiRosterEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryGroupId: pulumi.decodeOptionalInput(
        map['activeDirectoryGroupId'],
        pulumi.decodeString,
      ),
      lmsInstance: pulumi.decodeOptionalInput(
        map['lmsInstance'],
        pulumi.decodeString,
      ),
      ltiClientId: pulumi.decodeOptionalInput(
        map['ltiClientId'],
        pulumi.decodeString,
      ),
      ltiContextId: pulumi.decodeOptionalInput(
        map['ltiContextId'],
        pulumi.decodeString,
      ),
      ltiRosterEndpoint: pulumi.decodeOptionalInput(
        map['ltiRosterEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
