// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_mapping_location.dart';

/// InputMapping creates a 'virtual' property that will be injected into the properties before sending the request to the underlying API.
class const InputMapping({
  /// The name of the field that is going to be injected.
  final pulumi.Input<String?>? fieldName,

  /// The location where this mapping applies.
  final pulumi.Input<InputMappingLocation?>? location,

  /// Regex to evaluate on method to decide if input applies.
  final pulumi.Input<String?>? methodMatch,

  /// A jsonPath expression to select an element.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldName': ?fieldName,
      'location':
          ?pulumi.Input.mapOptionalInputValue<InputMappingLocation, String>(
            location,
            (value) => value.wireValue,
          ),
      'methodMatch': ?methodMatch,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldName: pulumi.decodeOptionalInput(
        map['fieldName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeEnumOptionalInput(
        map['location'],
        InputMappingLocation.fromValue,
      ),
      methodMatch: pulumi.decodeOptionalInput(
        map['methodMatch'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
