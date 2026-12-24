// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_reply_reference_response.dart';
import 'google_cloud_discoveryengine_v1alpha_search_response_summary_response.dart';

/// Defines a reply message to user.
class const GoogleCloudDiscoveryengineV1alphaReplyResponse({
  /// References in the reply.
  required final pulumi.Input<
    List<GoogleCloudDiscoveryengineV1alphaReplyReferenceResponse>
  >
  references,

  /// DEPRECATED: use `summary` instead. Text reply.
  required final pulumi.Input<String> reply,

  /// Summary based on search results.
  required final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaSearchResponseSummaryResponse
  >
  summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'references':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDiscoveryengineV1alphaReplyReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            references,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDiscoveryengineV1alphaReplyReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reply': reply,
      'summary':
          pulumi.Input.mapInputValue<
            GoogleCloudDiscoveryengineV1alphaSearchResponseSummaryResponse,
            Map<String, dynamic>
          >(summary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      references: pulumi.decodeInput(
        map['references'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDiscoveryengineV1alphaReplyReferenceResponse.fromMap,
        ),
      ),
      reply: pulumi.decodeInput(map['reply'], pulumi.decodeString),
      summary: pulumi.decodeObjectInput(
        map['summary'],
        GoogleCloudDiscoveryengineV1alphaSearchResponseSummaryResponse.fromMap,
      ),
    );
  }
}
