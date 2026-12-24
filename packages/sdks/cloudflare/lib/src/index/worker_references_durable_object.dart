// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerReferencesDurableObject({
  /// ID of the Durable Object namespace being used.
  final pulumi.Input<String?>? namespaceId,

  /// Name of the Durable Object namespace being used.
  final pulumi.Input<String?>? namespaceName,

  /// ID of the Worker using the Durable Object implementation.
  final pulumi.Input<String?>? workerId,

  /// Name of the Worker using the Durable Object implementation.
  final pulumi.Input<String?>? workerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'workerId': ?workerId,
      'workerName': ?workerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeOptionalInput(
        map['workerId'],
        pulumi.decodeString,
      ),
      workerName: pulumi.decodeOptionalInput(
        map['workerName'],
        pulumi.decodeString,
      ),
    );
  }
}
