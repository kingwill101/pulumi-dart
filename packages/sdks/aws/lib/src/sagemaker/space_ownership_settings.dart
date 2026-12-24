// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpaceOwnershipSettings({
  /// The user profile who is the owner of the private space.
  required final pulumi.Input<String> ownerUserProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ownerUserProfileName': ownerUserProfileName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ownerUserProfileName: pulumi.decodeInput(
        map['ownerUserProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
