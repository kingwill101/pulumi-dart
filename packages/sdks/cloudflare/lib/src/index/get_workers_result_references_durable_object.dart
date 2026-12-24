// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersResultReferencesDurableObject({
  /// ID of the Durable Object namespace being used.
  required final pulumi.Input<String> namespaceId,

  /// Name of the Durable Object namespace being used.
  required final pulumi.Input<String> namespaceName,

  /// ID of the Worker using the Durable Object implementation.
  required final pulumi.Input<String> workerId,

  /// Name of the Worker using the Durable Object implementation.
  required final pulumi.Input<String> workerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceId': namespaceId,
      'namespaceName': namespaceName,
      'workerId': workerId,
      'workerName': workerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
      workerName: pulumi.decodeInput(map['workerName'], pulumi.decodeString),
    );
  }
}
