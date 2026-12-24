// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_properties.dart';

/// Defines a desired runtime component.
class const TopologiesProperties({
  /// bindings description.
  final pulumi.Input<List<BindingProperties>?>? bindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BindingProperties>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  BindingProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, BindingProperties.fromMap),
      ),
    );
  }
}
