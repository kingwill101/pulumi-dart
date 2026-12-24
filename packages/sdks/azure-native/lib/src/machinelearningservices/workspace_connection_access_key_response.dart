// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceConnectionAccessKeyResponse({
  final pulumi.Input<String?>? accessKeyId,
  final pulumi.Input<String?>? secretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'secretAccessKey': ?secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
