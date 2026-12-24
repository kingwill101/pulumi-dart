// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for ConfigurationReference Resource
class const ConfigurationReferencePropertiesResponse({
  /// ArmId of Configuration resource
  final pulumi.Input<String?>? configurationResourceId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationResourceId': ?configurationResourceId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationResourceId: pulumi.decodeOptionalInput(
        map['configurationResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
