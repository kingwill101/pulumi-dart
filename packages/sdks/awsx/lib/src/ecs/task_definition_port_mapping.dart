// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_port_mapping_app_protocol.dart';

import 'package:pulumi_aws/lb.dart' as pulumi_aws_lb;

class const TaskDefinitionPortMapping({
  final pulumi.Input<TaskDefinitionPortMappingAppProtocol?>? appProtocol,
  final pulumi.Input<int?>? containerPort,
  final pulumi.Input<String?>? containerPortRange,
  final pulumi.Input<int?>? hostPort,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<pulumi_aws_lb.TargetGroup?>? targetGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appProtocol':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionPortMappingAppProtocol,
            String
          >(appProtocol, (value) => value.wireValue),
      'containerPort': ?containerPort,
      'containerPortRange': ?containerPortRange,
      'hostPort': ?hostPort,
      'name': ?name,
      'protocol': ?protocol,
      'targetGroup': ?targetGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appProtocol: pulumi.decodeEnumOptionalInput(
        map['appProtocol'],
        TaskDefinitionPortMappingAppProtocol.fromValue,
      ),
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      containerPortRange: pulumi.decodeOptionalInput(
        map['containerPortRange'],
        pulumi.decodeString,
      ),
      hostPort: pulumi.decodeOptionalInput(map['hostPort'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      targetGroup: pulumi.decodeOptionalInput(
        map['targetGroup'],
        (value) => value as pulumi_aws_lb.TargetGroup,
      ),
    );
  }
}
