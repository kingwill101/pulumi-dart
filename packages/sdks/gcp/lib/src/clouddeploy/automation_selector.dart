// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_selector_target.dart';

class const AutomationSelector({
  /// Contains attributes about a target.
  /// Structure is documented below.
  required final pulumi.Input<List<AutomationSelectorTarget>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targets':
          pulumi.Input.mapInputValue<
            List<AutomationSelectorTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationSelectorTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targets: pulumi.decodeInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationSelectorTarget.fromMap),
      ),
    );
  }
}
