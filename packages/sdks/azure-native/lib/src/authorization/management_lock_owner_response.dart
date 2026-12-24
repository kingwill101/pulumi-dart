// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Lock owner properties.
class const ManagementLockOwnerResponse({
  /// The application ID of the lock owner.
  final pulumi.Input<String?>? applicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applicationId': ?applicationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
