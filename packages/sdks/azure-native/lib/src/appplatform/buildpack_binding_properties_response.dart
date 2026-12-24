// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpack_binding_launch_properties_response.dart';

/// Properties of a buildpack binding
class const BuildpackBindingPropertiesResponse({
  /// Buildpack Binding Type
  final pulumi.Input<String?>? bindingType,

  /// The object describes the buildpack binding launch properties
  final pulumi.Input<BuildpackBindingLaunchPropertiesResponse?>?
  launchProperties,

  /// State of the Buildpack Binding.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingType': ?bindingType,
      'launchProperties':
          ?pulumi.Input.mapOptionalInputValue<
            BuildpackBindingLaunchPropertiesResponse,
            Map<String, dynamic>
          >(launchProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingType: pulumi.decodeOptionalInput(
        map['bindingType'],
        pulumi.decodeString,
      ),
      launchProperties: pulumi.decodeOptionalObjectInput(
        map['launchProperties'],
        BuildpackBindingLaunchPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
