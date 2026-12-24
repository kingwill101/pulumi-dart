// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_timeouts.dart';

/// {@template pulumi_datazone_user_profile_user_profile_args_doc}
/// The set of arguments for UserProfile.
/// {@endtemplate}
/// {@macro pulumi_datazone_user_profile_user_profile_args_doc}
class const UserProfileArgs({
  /// The domain identifier.
  required final pulumi.Input<String> domainIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user profile status.
  final pulumi.Input<String?>? status,
  final pulumi.Input<UserProfileTimeouts?>? timeouts,

  /// The user identifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userIdentifier,

  /// The user type.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainIdentifier': domainIdentifier,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'userIdentifier': userIdentifier,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        UserProfileTimeouts.fromMap,
      ),
      userIdentifier: pulumi.decodeInput(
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
