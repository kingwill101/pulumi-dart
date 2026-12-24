// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FtpServerInternalConfigConsumerAcceptList({
  /// The maximum number of Private Service Connect endpoints that can be created in the consumer project.
  required final pulumi.Input<int> connectionLimit,

  /// The project that is allowed to connect, in the format `projects/{project}`.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionLimit': connectionLimit,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionLimit: pulumi.decodeInput(
        map['connectionLimit'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
