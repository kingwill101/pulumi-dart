// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference to a user assigned identity associated with the Batch pool which a compute node will use.
class const ComputeNodeIdentityReferenceResponse({
  /// The ARM resource id of the user assigned identity.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': ?resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
