// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubEventHandlerAuth({
  /// Specify the identity ID of the target resource.
  ///
  /// &gt; **Note:** `managedIdentityId` is required if the auth block is defined
  required final pulumi.Input<String> managedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedIdentityId': managedIdentityId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedIdentityId: pulumi.decodeInput(
        map['managedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
