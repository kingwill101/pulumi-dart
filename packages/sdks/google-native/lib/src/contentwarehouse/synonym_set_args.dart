// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_synonym_set_synonym.dart';

/// {@template pulumi_contentwarehouse_v1_synonym_set_args_doc}
/// The set of arguments for SynonymSet.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_synonym_set_args_doc}
class const SynonymSetArgs({
  /// This is a freeform field. Example contexts can be "sales," "engineering," "real estate," "accounting," etc. The context can be supplied during search requests.
  final pulumi.Input<String?>? context,
  final pulumi.Input<String?>? location,

  /// The resource name of the SynonymSet This is mandatory for google.api.resource. Format: projects/{project_number}/locations/{location}/synonymSets/{context}.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// List of Synonyms for the context.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1SynonymSetSynonym>?>?
  synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'synonyms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1SynonymSetSynonym>,
            List<Map<String, dynamic>>
          >(
            synonyms,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1SynonymSetSynonym,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1SynonymSetSynonym.fromMap,
        ),
      ),
    );
  }
}
