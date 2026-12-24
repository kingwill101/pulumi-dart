// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_attribute.dart';

/// AutomationResourceSelector contains the information to select the resources to which an Automation is going to be applied.
class const AutomationResourceSelector({
  /// Contains attributes about a target.
  final pulumi.Input<List<TargetAttribute>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetAttribute>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<TargetAttribute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, TargetAttribute.fromMap),
      ),
    );
  }
}
