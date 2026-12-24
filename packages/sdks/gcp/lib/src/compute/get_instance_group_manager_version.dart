// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_group_manager_version_target_size.dart';

class const GetInstanceGroupManagerVersion({
  /// The full URL to an instance template from which all new instances of this version will be created.
  required final pulumi.Input<String> instanceTemplate,

  /// The name of the instance group. Either `name` or `selfLink` must be provided.
  required final pulumi.Input<String> name,

  /// The number of instances calculated as a fixed number or a percentage depending on the settings.
  required final pulumi.Input<List<GetInstanceGroupManagerVersionTargetSize>>
  targetSizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceTemplate': instanceTemplate,
      'name': name,
      'targetSizes':
          pulumi.Input.mapInputValue<
            List<GetInstanceGroupManagerVersionTargetSize>,
            List<Map<String, dynamic>>
          >(
            targetSizes,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceGroupManagerVersionTargetSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceTemplate: pulumi.decodeInput(
        map['instanceTemplate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetSizes: pulumi.decodeInput(
        map['targetSizes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupManagerVersionTargetSize.fromMap,
        ),
      ),
    );
  }
}
