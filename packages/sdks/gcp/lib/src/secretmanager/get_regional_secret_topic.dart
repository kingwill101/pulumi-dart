// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionalSecretTopic({
  /// The resource name of the Pub/Sub topic that will be published to, in the following format:
  /// projects/*/topics/*. For publication to succeed, the Secret Manager Service
  /// Agent service account must have pubsub.publisher permissions on the topic.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
