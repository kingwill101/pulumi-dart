// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_reply_reference.dart';
import 'google_cloud_discoveryengine_v1alpha_search_response_summary.dart';

/// Defines a reply message to user.
class const GoogleCloudDiscoveryengineV1alphaReply({
  /// References in the reply.
  final pulumi.Input<List<GoogleCloudDiscoveryengineV1alphaReplyReference>?>?
  references,

  /// DEPRECATED: use `summary` instead. Text reply.
  final pulumi.Input<String?>? reply,

  /// Summary based on search results.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaSearchResponseSummary?>?
  summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'references':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDiscoveryengineV1alphaReplyReference>,
            List<Map<String, dynamic>>
          >(
            references,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDiscoveryengineV1alphaReplyReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reply': ?reply,
      'summary':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaSearchResponseSummary,
            Map<String, dynamic>
          >(summary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      references: pulumi.decodeOptionalInput(
        map['references'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDiscoveryengineV1alphaReplyReference.fromMap,
        ),
      ),
      reply: pulumi.decodeOptionalInput(map['reply'], pulumi.decodeString),
      summary: pulumi.decodeOptionalObjectInput(
        map['summary'],
        GoogleCloudDiscoveryengineV1alphaSearchResponseSummary.fromMap,
      ),
    );
  }
}
