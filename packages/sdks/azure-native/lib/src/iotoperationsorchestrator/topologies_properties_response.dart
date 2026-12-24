// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_properties_response.dart';

/// Defines a desired runtime component.
class const TopologiesPropertiesResponse({
  /// bindings description.
  final pulumi.Input<List<BindingPropertiesResponse>?>? bindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BindingPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  BindingPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) =>
            pulumi.decodeObjectList(value, BindingPropertiesResponse.fromMap),
      ),
    );
  }
}
