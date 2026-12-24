// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobTemplateTemplateContainerPort({
  /// Port number the container listens on. This must be a valid TCP port number, 0 &lt; containerPort &lt; 65536.
  required final pulumi.Input<int> containerPort,

  /// The name of the Cloud Run v2 Job.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerPort': containerPort, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
