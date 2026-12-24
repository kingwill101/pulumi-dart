// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to the APM
class const ApmReferenceResponse({
  /// Resource Id of the APM
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
