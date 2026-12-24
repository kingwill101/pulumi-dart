// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_filter_parameters.dart';

/// Model that represents a simple target filter.
class const SimpleFilter({
  /// Model that represents the Simple filter parameters.
  final pulumi.Input<SimpleFilterParameters?>? parameters,

  /// Enum that discriminates between filter types. Currently only `Simple` type is supported.
  /// Expected value is 'Simple'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleFilterParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        SimpleFilterParameters.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
