// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_google_search_tool_prompt_config.dart';

class const ToolGoogleSearchTool({
  /// Content will be fetched directly from these URLs for context and grounding.
  /// More details: https://cloud.google.com/vertex-ai/generative-ai/docs/url-context.
  /// Example: "https://example.com/path.html". A maximum of 20 URLs are allowed.
  final pulumi.Input<List<String>?>? contextUrls,

  /// Description of the tool's purpose.
  final pulumi.Input<String?>? description,

  /// List of domains to be excluded from the search results.
  /// Example: "example.com".
  /// A maximum of 2000 domains can be excluded.
  final pulumi.Input<List<String>?>? excludeDomains,

  /// The name of the tool.
  required final pulumi.Input<String> name,

  /// Specifies domain names to guide the search.
  /// The model will be instructed to prioritize these domains
  /// when formulating queries for google search.
  /// This is a best-effort hint and these domains may or may
  /// not be exclusively reflected in the final search results.
  /// Example: "example.com", "another.site".
  /// A maximum of 20 domains can be specified.
  final pulumi.Input<List<String>?>? preferredDomains,

  /// Optional. Prompt instructions passed to planner on how the search results should be
  /// processed for text and voice.
  /// Structure is documented below.
  final pulumi.Input<ToolGoogleSearchToolPromptConfig?>? promptConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextUrls': ?contextUrls,
      'description': ?description,
      'excludeDomains': ?excludeDomains,
      'name': name,
      'preferredDomains': ?preferredDomains,
      'promptConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolGoogleSearchToolPromptConfig,
            Map<String, dynamic>
          >(promptConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextUrls: pulumi.decodeOptionalInput(
        map['contextUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludeDomains: pulumi.decodeOptionalInput(
        map['excludeDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preferredDomains: pulumi.decodeOptionalInput(
        map['preferredDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      promptConfig: pulumi.decodeOptionalObjectInput(
        map['promptConfig'],
        ToolGoogleSearchToolPromptConfig.fromMap,
      ),
    );
  }
}
