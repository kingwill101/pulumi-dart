// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_synonym_set_synonym_response.dart';

/// Result data returned by getSynonymSet.
class const GetSynonymSetResult({
  /// This is a freeform field. Example contexts can be "sales," "engineering," "real estate," "accounting," etc. The context can be supplied during search requests.
  final String? context,

  /// The resource name of the SynonymSet This is mandatory for google.api.resource. Format: projects/{project_number}/locations/{location}/synonymSets/{context}.
  final String? name,

  /// List of Synonyms for the context.
  final List<GoogleCloudContentwarehouseV1SynonymSetSynonymResponse>? synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'name': ?name,
      'synonyms': ?switch (synonyms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudContentwarehouseV1SynonymSetSynonymResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptional(map['context'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      synonyms: pulumi.decodeOptional(
        map['synonyms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1SynonymSetSynonymResponse.fromMap,
        ),
      ),
    );
  }
}
