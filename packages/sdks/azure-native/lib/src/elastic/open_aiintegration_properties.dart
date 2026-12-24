// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Open AI Integration details.
class const OpenAIIntegrationProperties({
  /// Value of API key for Open AI resource
  final pulumi.Input<String?>? key,

  /// The API endpoint for Open AI resource
  final pulumi.Input<String?>? openAIResourceEndpoint,

  /// The resource name of Open AI resource
  final pulumi.Input<String?>? openAIResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'openAIResourceEndpoint': ?openAIResourceEndpoint,
      'openAIResourceId': ?openAIResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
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
