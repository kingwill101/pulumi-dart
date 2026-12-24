// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationFilterContaining({
  /// Filter the list of organizations to the ones that contain this particular
  /// account.
  final pulumi.Input<String?>? account,

  /// Filter the list of organizations to the ones that contain this particular
  /// organization.
  final pulumi.Input<String?>? organization,

  /// Filter the list of organizations to the ones that contain this particular
  /// user.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'organization': ?organization,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
