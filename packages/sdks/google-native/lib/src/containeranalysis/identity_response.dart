// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The unique identifier of the update.
class const IdentityResponse({
  /// The revision number of the update.
  required final pulumi.Input<int> revision,

  /// The revision independent identifier of the update.
  required final pulumi.Input<String> updateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revision': revision, 'updateId': updateId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      updateId: pulumi.decodeInput(map['updateId'], pulumi.decodeString),
    );
  }
}
