// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryPubsubConfig({
  /// The format of the Cloud Pub/Sub messages.
  /// - PROTOBUF: The message payload is a serialized protocol buffer of SourceRepoEvent.
  /// - JSON: The message payload is a JSON string of SourceRepoEvent.
  /// Possible values are: `PROTOBUF`, `JSON`.
  required final pulumi.Input<String> messageFormat,

  /// Email address of the service account used for publishing Cloud Pub/Sub messages.
  /// This service account needs to be in the same project as the PubsubConfig. When added,
  /// the caller needs to have iam.serviceAccounts.actAs permission on this service account.
  /// If unspecified, it defaults to the compute engine default service account.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageFormat': messageFormat,
      'serviceAccountEmail': ?serviceAccountEmail,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageFormat: pulumi.decodeInput(
        map['messageFormat'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
