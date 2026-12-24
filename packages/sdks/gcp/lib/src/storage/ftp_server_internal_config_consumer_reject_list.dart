// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FtpServerInternalConfigConsumerRejectList({
  /// The project that is rejected from connecting, in the format `projects/{project}`.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
