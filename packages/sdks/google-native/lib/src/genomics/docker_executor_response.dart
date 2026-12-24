// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Docker execuctor specification.
class const DockerExecutorResponse({
  /// The command or newline delimited script to run. The command string will be executed within a bash shell. If the command exits with a non-zero exit code, output parameter de-localization will be skipped and the pipeline operation's `error` field will be populated. Maximum command string length is 16384.
  required final pulumi.Input<String> cmd,

  /// Image name from either Docker Hub or Google Container Registry. Users that run pipelines must have READ access to the image.
  required final pulumi.Input<String> imageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cmd': cmd, 'imageName': imageName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmd: pulumi.decodeInput(map['cmd'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
    );
  }
}
