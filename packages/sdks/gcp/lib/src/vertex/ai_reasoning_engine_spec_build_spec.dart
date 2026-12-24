// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecBuildSpec({
  /// Optional. The service account that the Cloud Build builder runs as.
  final pulumi.Input<String?>? serviceAccount,

  /// Optional. The resource name of the Cloud Build WorkerPool to use for the build.
  final pulumi.Input<String?>? workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount': ?serviceAccount,
      'workerPool': ?workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      workerPool: pulumi.decodeOptionalInput(
        map['workerPool'],
        pulumi.decodeString,
      ),
    );
  }
}
