// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetRowLevelPermissionDataSet({
  required final pulumi.Input<String> arn,
  required final pulumi.Input<String> formatVersion,
  required final pulumi.Input<String> namespace,
  required final pulumi.Input<String> permissionPolicy,
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'formatVersion': formatVersion,
      'namespace': namespace,
      'permissionPolicy': permissionPolicy,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      formatVersion: pulumi.decodeInput(
        map['formatVersion'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      permissionPolicy: pulumi.decodeInput(
        map['permissionPolicy'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
