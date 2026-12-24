// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantPrincipalUser({
  /// Filter to grant access to all users. Empty block.
  final pulumi.Input<Map<String, dynamic>?>? allUsersGrantFilter,

  /// Identifier of the user principal.
  final pulumi.Input<String?>? userIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allUsersGrantFilter': ?allUsersGrantFilter,
      'userIdentifier': ?userIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allUsersGrantFilter: pulumi.decodeOptionalInput(
        map['allUsersGrantFilter'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      userIdentifier: pulumi.decodeOptionalInput(
        map['userIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
