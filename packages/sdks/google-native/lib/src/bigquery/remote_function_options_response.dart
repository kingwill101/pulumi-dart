// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for a remote user-defined function.
class const RemoteFunctionOptionsResponse({
  /// Fully qualified name of the user-provided connection object which holds the authentication information to send requests to the remote service. Format: ```"projects/{projectId}/locations/{locationId}/connections/{connectionId}"```
  required final pulumi.Input<String> connection,

  /// Endpoint of the user-provided remote service, e.g. ```https://us-east1-my_gcf_project.cloudfunctions.net/remote_add```
  required final pulumi.Input<String> endpoint,

  /// Max number of rows in each batch sent to the remote service. If absent or if 0, BigQuery dynamically decides the number of rows in a batch.
  required final pulumi.Input<String> maxBatchingRows,

  /// User-defined context as a set of key/value pairs, which will be sent as function invocation context together with batched arguments in the requests to the remote service. The total number of bytes of keys and values must be less than 8KB.
  required final pulumi.Input<Map<String, String>> userDefinedContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection': connection,
      'endpoint': endpoint,
      'maxBatchingRows': maxBatchingRows,
      'userDefinedContext': userDefinedContext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeInput(map['connection'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      maxBatchingRows: pulumi.decodeInput(
        map['maxBatchingRows'],
        pulumi.decodeString,
      ),
      userDefinedContext: pulumi.decodeInput(
        map['userDefinedContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
