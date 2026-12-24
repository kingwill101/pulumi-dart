// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains metadata about the user who performed an action, such as creating a release or finalizing a version.
class const ActingUserResponse({
  /// The email address of the user when the user performed the action.
  required final pulumi.Input<String> email,

  /// A profile image URL for the user. May not be present if the user has changed their email address or deleted their account.
  required final pulumi.Input<String> imageUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'imageUrl': imageUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      imageUrl: pulumi.decodeInput(map['imageUrl'], pulumi.decodeString),
    );
  }
}
