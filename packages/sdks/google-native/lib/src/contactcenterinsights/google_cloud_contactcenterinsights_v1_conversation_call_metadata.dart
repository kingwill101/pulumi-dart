// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Call-specific metadata.
class const GoogleCloudContactcenterinsightsV1ConversationCallMetadata({
  /// The audio channel that contains the agent.
  final pulumi.Input<int?>? agentChannel,

  /// The audio channel that contains the customer.
  final pulumi.Input<int?>? customerChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentChannel': ?agentChannel,
      'customerChannel': ?customerChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentChannel: pulumi.decodeOptionalInput(
        map['agentChannel'],
        pulumi.decodeInt,
      ),
      customerChannel: pulumi.decodeOptionalInput(
        map['customerChannel'],
        pulumi.decodeInt,
      ),
    );
  }
}
