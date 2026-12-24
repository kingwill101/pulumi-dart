// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_detail.dart';
import 'user_profile_timeouts.dart';

/// Input properties used for looking up and filtering UserProfile resources.
class const UserProfileState({
  /// Details about the user profile.
  final pulumi.Input<List<UserProfileDetail>?>? details,

  /// The domain identifier.
  final pulumi.Input<String?>? domainIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user profile status.
  final pulumi.Input<String?>? status,
  final pulumi.Input<UserProfileTimeouts?>? timeouts,

  /// The user profile type.
  final pulumi.Input<String?>? type,

  /// The user identifier.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userIdentifier,

  /// The user type.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProfileDetail>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domainIdentifier': ?domainIdentifier,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'userIdentifier': ?userIdentifier,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, UserProfileDetail.fromMap),
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        UserProfileTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userIdentifier: pulumi.decodeOptionalInput(
        map['userIdentifier'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
