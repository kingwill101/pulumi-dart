// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_accelerator_component_response.dart';

/// Application accelerator properties payload
class const ApplicationAcceleratorPropertiesResponse({
  /// Collection of components belong to application accelerator.
  required final pulumi.Input<List<ApplicationAcceleratorComponentResponse>>
  components,

  /// State of the application accelerator.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components':
          pulumi.Input.mapInputValue<
            List<ApplicationAcceleratorComponentResponse>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAcceleratorComponentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationAcceleratorComponentResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
