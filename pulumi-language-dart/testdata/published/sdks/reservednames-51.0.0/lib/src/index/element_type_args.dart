import 'package:pulumi/pulumi.dart' as pulumi;

import 'element_type.dart';

/// {@template pulumi_index_element_type_args_doc}
/// The set of arguments for ElementType.
/// {@endtemplate}
/// {@macro pulumi_index_element_type_args_doc}
class const ElementTypeArgs({
  required final pulumi.Input<ElementType> elementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementType':
          pulumi.Input.mapInputValue<ElementType, Map<String, dynamic>>(
            elementType,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementType: pulumi.decodeObjectInput(
        map['elementType'],
        ElementType.fromMap,
      ),
    );
  }
}
