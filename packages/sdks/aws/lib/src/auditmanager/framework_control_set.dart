// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_control_set_control.dart';

class const FrameworkControlSet({
  /// Configuration block(s) for the controls within the control set. See `controls` Block below for details.
  final pulumi.Input<List<FrameworkControlSetControl>?>? controls,

  /// Unique identifier for the framework.
  final pulumi.Input<String?>? id,

  /// Name of the control set.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controls':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrameworkControlSetControl>,
            List<Map<String, dynamic>>
          >(
            controls,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkControlSetControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controls: pulumi.decodeOptionalInput(
        map['controls'],
        (value) =>
            pulumi.decodeObjectList(value, FrameworkControlSetControl.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
