// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_target_type_tasks_render_container.dart';

class const CustomTargetTypeTasksRender({
  /// This task is represented by a container that is executed in the Cloud Build execution environment.
  /// Structure is documented below.
  final pulumi.Input<CustomTargetTypeTasksRenderContainer?>? container,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            CustomTargetTypeTasksRenderContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        CustomTargetTypeTasksRenderContainer.fromMap,
      ),
    );
  }
}
