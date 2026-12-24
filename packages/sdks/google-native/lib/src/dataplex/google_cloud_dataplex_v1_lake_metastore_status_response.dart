// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of Lake and Dataproc Metastore service instance association.
class const GoogleCloudDataplexV1LakeMetastoreStatusResponse({
  /// The URI of the endpoint used to access the Metastore service.
  required final pulumi.Input<String> endpoint,

  /// Additional information about the current status.
  required final pulumi.Input<String> message,

  /// Current state of association.
  required final pulumi.Input<String> state,

  /// Last update time of the metastore status of the lake.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'message': message,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
