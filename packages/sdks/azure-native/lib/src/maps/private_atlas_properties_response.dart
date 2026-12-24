// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Atlas resource properties
class const PrivateAtlasPropertiesResponse({
  /// The state of the resource provisioning, terminal states: Succeeded, Failed, Canceled
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provisioningState': ?provisioningState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
