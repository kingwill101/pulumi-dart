// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines reference to a public IP.
class const PublicIpReferenceResponse({
  /// Gets the ARM resource ID of the tracked resource being referenced.
  required final pulumi.Input<String> sourceArmResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceArmResourceId': sourceArmResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceArmResourceId: pulumi.decodeInput(
        map['sourceArmResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
