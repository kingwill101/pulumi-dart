// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineDestinationNetworkConfig({
  /// Name of the NetworkAttachment that allows access to the consumer VPC.
  /// Format:
  /// `projects/{PROJECT_ID}/regions/{REGION}/networkAttachments/{NETWORK_ATTACHMENT_NAME}`
  /// Required for HTTP endpoint destinations. Must not be specified for
  /// Workflows, MessageBus, or Topic destinations.
  final pulumi.Input<String?>? networkAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkAttachment': ?networkAttachment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAttachment: pulumi.decodeOptionalInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
