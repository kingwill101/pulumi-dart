// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationFilterMember({
  /// Filter organizations to those where the given user, by email, is an active member of
  /// that exact organization. This does not include hierarchy-derived access.
  final pulumi.Input<String?>? email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
    );
  }
}
