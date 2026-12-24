// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionDevice({
  final pulumi.Input<String?>? containerPath,
  final pulumi.Input<String?>? hostPath,
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'hostPath': ?hostPath,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      hostPath: pulumi.decodeOptionalInput(
        map['hostPath'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
