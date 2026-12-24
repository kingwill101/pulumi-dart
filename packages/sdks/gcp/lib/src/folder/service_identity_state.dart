// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceIdentity resources.
class const ServiceIdentityState({
  /// The email address of the Google managed service account.
  final pulumi.Input<String?>? email,

  /// The folder in which the resource belongs.
  final pulumi.Input<String?>? folder,

  /// The Identity of the Google managed service account in the form 'serviceAccount:{email}'. This value is often used to refer to the service account in order to grant IAM permissions.
  final pulumi.Input<String?>? member,

  /// The service to generate identity for.
  ///
  /// - - -
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'folder': ?folder,
      'member': ?member,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      member: pulumi.decodeOptionalInput(map['member'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
