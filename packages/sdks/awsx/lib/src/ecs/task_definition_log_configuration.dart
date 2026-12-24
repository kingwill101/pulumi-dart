// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_secret.dart';

class const TaskDefinitionLogConfiguration({
  required final pulumi.Input<String> logDriver,
  final pulumi.Input<dynamic>? options,
  final pulumi.Input<List<TaskDefinitionSecret>?>? secretOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDriver': logDriver,
      'options': ?options,
      'secretOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionSecret>,
            List<Map<String, dynamic>>
          >(
            secretOptions,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDriver: pulumi.decodeInput(map['logDriver'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(map['options'], (value) => value),
      secretOptions: pulumi.decodeOptionalInput(
        map['secretOptions'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionSecret.fromMap),
      ),
    );
  }
}
