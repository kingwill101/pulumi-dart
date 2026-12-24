// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_framework_control_set_control.dart';

class const GetFrameworkControlSet({
  required final pulumi.Input<List<GetFrameworkControlSetControl>> controls,

  /// Unique identifier for the framework.
  required final pulumi.Input<String> id,

  /// Name of the framework.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controls':
          pulumi.Input.mapInputValue<
            List<GetFrameworkControlSetControl>,
            List<Map<String, dynamic>>
          >(
            controls,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrameworkControlSetControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controls: pulumi.decodeInput(
        map['controls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrameworkControlSetControl.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
