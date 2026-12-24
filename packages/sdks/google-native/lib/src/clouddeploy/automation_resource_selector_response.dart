// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_attribute_response.dart';

/// AutomationResourceSelector contains the information to select the resources to which an Automation is going to be applied.
class const AutomationResourceSelectorResponse({
  /// Contains attributes about a target.
  required final pulumi.Input<List<TargetAttributeResponse>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targets':
          pulumi.Input.mapInputValue<
            List<TargetAttributeResponse>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  TargetAttributeResponse,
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
            pulumi.decodeObjectList(value, TargetAttributeResponse.fromMap),
      ),
    );
  }
}
