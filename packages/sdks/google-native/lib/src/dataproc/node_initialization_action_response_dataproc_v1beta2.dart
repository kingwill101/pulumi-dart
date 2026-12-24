// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an executable to run on a fully configured node and a timeout period for executable completion.
class const NodeInitializationActionResponseDataprocV1beta2({
  /// Cloud Storage URI of executable file.
  required final pulumi.Input<String> executableFile,

  /// Optional. Amount of time executable has to complete. Default is 10 minutes (see JSON representation of Duration (https://developers.google.com/protocol-buffers/docs/proto3#json)).Cluster creation fails with an explanatory error message (the name of the executable that caused the error and the exceeded timeout period) if the executable is not completed at end of the timeout period.
  required final pulumi.Input<String> executionTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executableFile': executableFile,
      'executionTimeout': executionTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executableFile: pulumi.decodeInput(
        map['executableFile'],
        pulumi.decodeString,
      ),
      executionTimeout: pulumi.decodeInput(
        map['executionTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
