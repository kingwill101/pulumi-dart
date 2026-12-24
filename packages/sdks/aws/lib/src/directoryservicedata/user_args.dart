// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservicedata_user_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_directoryservicedata_user_user_args_doc}
class const UserArgs({
  /// ID of the Directory that's associated with the user.
  required final pulumi.Input<String> directoryId,

  /// Email address of the user.
  final pulumi.Input<String?>? emailAddress,

  /// First name of the user.
  final pulumi.Input<String?>? givenName,

  /// Region where the user is managed. Defaults to the provider region.
  final pulumi.Input<String?>? region,

  /// SAM account name of the user. Must contain only word characters, hyphens, and periods.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> samAccountName,

  /// Last name of the user.
  final pulumi.Input<String?>? surname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': directoryId,
      'emailAddress': ?emailAddress,
      'givenName': ?givenName,
      'region': ?region,
      'samAccountName': samAccountName,
      'surname': ?surname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      givenName: pulumi.decodeOptionalInput(
        map['givenName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samAccountName: pulumi.decodeInput(
        map['samAccountName'],
        pulumi.decodeString,
      ),
      surname: pulumi.decodeOptionalInput(map['surname'], pulumi.decodeString),
    );
  }
}
