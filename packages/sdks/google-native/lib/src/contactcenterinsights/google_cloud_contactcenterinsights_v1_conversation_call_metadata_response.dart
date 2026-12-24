// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Call-specific metadata.
class const GoogleCloudContactcenterinsightsV1ConversationCallMetadataResponse({
  /// The audio channel that contains the agent.
  required final pulumi.Input<int> agentChannel,

  /// The audio channel that contains the customer.
  required final pulumi.Input<int> customerChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentChannel': agentChannel,
      'customerChannel': customerChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentChannel: pulumi.decodeInput(map['agentChannel'], pulumi.decodeInt),
      customerChannel: pulumi.decodeInput(
        map['customerChannel'],
        pulumi.decodeInt,
      ),
    );
  }
}
