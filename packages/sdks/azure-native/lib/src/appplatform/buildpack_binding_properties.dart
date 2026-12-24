// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpack_binding_launch_properties.dart';

/// Properties of a buildpack binding
class const BuildpackBindingProperties({
  /// Buildpack Binding Type
  final pulumi.Input<dynamic>? bindingType,

  /// The object describes the buildpack binding launch properties
  final pulumi.Input<BuildpackBindingLaunchProperties?>? launchProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingType': ?bindingType,
      'launchProperties':
          ?pulumi.Input.mapOptionalInputValue<
            BuildpackBindingLaunchProperties,
            Map<String, dynamic>
          >(launchProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingType: pulumi.decodeOptionalInput(
        map['bindingType'],
        (value) => value,
      ),
      launchProperties: pulumi.decodeOptionalObjectInput(
        map['launchProperties'],
        BuildpackBindingLaunchProperties.fromMap,
      ),
    );
  }
}
