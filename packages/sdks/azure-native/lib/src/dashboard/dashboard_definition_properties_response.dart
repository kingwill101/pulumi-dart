// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to the dashboard definition.
class const DashboardDefinitionPropertiesResponse({
  /// The provisioning state of the dashboard definition resource.
  required final pulumi.Input<String> provisioningState,

  /// The dashboard definition data in JSON format.
  final pulumi.Input<String?>? serializedData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'serializedData': ?serializedData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serializedData: pulumi.decodeOptionalInput(
        map['serializedData'],
        pulumi.decodeString,
      ),
    );
  }
}
