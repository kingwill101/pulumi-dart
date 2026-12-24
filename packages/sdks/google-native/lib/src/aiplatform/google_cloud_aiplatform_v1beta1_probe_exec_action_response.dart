// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExecAction specifies a command to execute.
class const GoogleCloudAiplatformV1beta1ProbeExecActionResponse({
  /// Command is the command line to execute inside the container, the working directory for the command is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
  required final pulumi.Input<List<String>> command,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'command': command};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
