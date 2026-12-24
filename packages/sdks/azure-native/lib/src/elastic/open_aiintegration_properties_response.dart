// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Open AI Integration details.
class const OpenAIIntegrationPropertiesResponse({
  /// Value of API key for Open AI resource
  final pulumi.Input<String?>? key,

  /// Last Update Timestamp for key updation
  required final pulumi.Input<String> lastRefreshAt,

  /// The API endpoint for Open AI resource
  final pulumi.Input<String?>? openAIResourceEndpoint,

  /// The resource name of Open AI resource
  final pulumi.Input<String?>? openAIResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'lastRefreshAt': lastRefreshAt,
      'openAIResourceEndpoint': ?openAIResourceEndpoint,
      'openAIResourceId': ?openAIResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      lastRefreshAt: pulumi.decodeInput(
        map['lastRefreshAt'],
        pulumi.decodeString,
      ),
      openAIResourceEndpoint: pulumi.decodeOptionalInput(
        map['openAIResourceEndpoint'],
        pulumi.decodeString,
      ),
      openAIResourceId: pulumi.decodeOptionalInput(
        map['openAIResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
