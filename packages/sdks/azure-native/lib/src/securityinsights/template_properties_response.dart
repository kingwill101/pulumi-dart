// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author_response.dart';
import 'metadata_categories_response.dart';
import 'metadata_dependencies_response.dart';
import 'metadata_source_response.dart';
import 'metadata_support_response.dart';

/// Template property bag.
class const TemplatePropertiesResponse({
  /// The creator of the content item.
  final pulumi.Input<MetadataAuthorResponse?>? author,

  /// Categories for the item
  final pulumi.Input<MetadataCategoriesResponse?>? categories,

  /// Static ID for the content.  Used to identify dependencies and content from solutions or community.  Hard-coded/static for out of the box content and solutions. Dynamic for user-created.  This is the resource name
  required final pulumi.Input<String> contentId,

  /// The kind of content the template is for.
  required final pulumi.Input<String> contentKind,

  /// Unique ID for the content. It should be generated based on the contentId of the package, contentId of the template, contentKind of the template and the contentVersion of the template
  required final pulumi.Input<String> contentProductId,

  /// Schema version of the content. Can be used to distinguish between different flow based on the schema version
  final pulumi.Input<String?>? contentSchemaVersion,

  /// The custom version of the content. A optional free text
  final pulumi.Input<String?>? customVersion,

  /// Dependant templates. Expandable.
  required final pulumi.Input<List<TemplatePropertiesResponse>>
  dependantTemplates,

  /// Dependencies for the content item, what other content items it requires to work.  Can describe more complex dependencies using a recursive/nested structure. For a single dependency an id/kind/version can be supplied or operator/criteria for complex formats.
  final pulumi.Input<MetadataDependenciesResponse?>? dependencies,

  /// The display name of the template
  required final pulumi.Input<String> displayName,

  /// first publish date content item
  final pulumi.Input<String?>? firstPublishDate,

  /// the icon identifier. this id can later be fetched from the content metadata
  final pulumi.Input<String?>? icon,

  /// Flag indicates if this template is deprecated
  required final pulumi.Input<String> isDeprecated,

  /// last publish date for the content item
  final pulumi.Input<String?>? lastPublishDate,

  /// The JSON of the ARM template to deploy active content. Expandable.
  final pulumi.Input<dynamic>? mainTemplate,

  /// the package Id contains this template
  required final pulumi.Input<String> packageId,

  /// the packageKind of the package contains this template
  final pulumi.Input<String?>? packageKind,

  /// the name of the package contains this template
  final pulumi.Input<String?>? packageName,

  /// Version of the package.  Default and recommended format is numeric (e.g. 1, 1.0, 1.0.0, 1.0.0.0), following ARM metadata best practices.  Can also be any string, but then we cannot guarantee any version checks
  required final pulumi.Input<String> packageVersion,

  /// preview image file names. These will be taken from the solution artifacts
  final pulumi.Input<List<String>?>? previewImages,

  /// preview image file names. These will be taken from the solution artifacts. used for dark theme support
  final pulumi.Input<List<String>?>? previewImagesDark,

  /// Providers for the content item
  final pulumi.Input<List<String>?>? providers,

  /// Source of the content.  This is where/how it was created.
  required final pulumi.Input<MetadataSourceResponse> source,

  /// Support information for the template - type, name, contact information
  final pulumi.Input<MetadataSupportResponse?>? support,

  /// the tactics the resource covers
  final pulumi.Input<List<String>?>? threatAnalysisTactics,

  /// the techniques the resource covers, these have to be aligned with the tactics being used
  final pulumi.Input<List<String>?>? threatAnalysisTechniques,

  /// Version of the content.  Default and recommended format is numeric (e.g. 1, 1.0, 1.0.0, 1.0.0.0), following ARM metadata best practices.  Can also be any string, but then we cannot guarantee any version checks
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataAuthorResponse,
            Map<String, dynamic>
          >(author, (value) => value.toMap()),
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataCategoriesResponse,
            Map<String, dynamic>
          >(categories, (value) => value.toMap()),
      'contentId': contentId,
      'contentKind': contentKind,
      'contentProductId': contentProductId,
      'contentSchemaVersion': ?contentSchemaVersion,
      'customVersion': ?customVersion,
      'dependantTemplates':
          pulumi.Input.mapInputValue<
            List<TemplatePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            dependantTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  TemplatePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dependencies':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataDependenciesResponse,
            Map<String, dynamic>
          >(dependencies, (value) => value.toMap()),
      'displayName': displayName,
      'firstPublishDate': ?firstPublishDate,
      'icon': ?icon,
      'isDeprecated': isDeprecated,
      'lastPublishDate': ?lastPublishDate,
      'mainTemplate': ?mainTemplate,
      'packageId': packageId,
      'packageKind': ?packageKind,
      'packageName': ?packageName,
      'packageVersion': packageVersion,
      'previewImages': ?previewImages,
      'previewImagesDark': ?previewImagesDark,
      'providers': ?providers,
      'source':
          pulumi.Input.mapInputValue<
            MetadataSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'support':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataSupportResponse,
            Map<String, dynamic>
          >(support, (value) => value.toMap()),
      'threatAnalysisTactics': ?threatAnalysisTactics,
      'threatAnalysisTechniques': ?threatAnalysisTechniques,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalObjectInput(
        map['author'],
        MetadataAuthorResponse.fromMap,
      ),
      categories: pulumi.decodeOptionalObjectInput(
        map['categories'],
        MetadataCategoriesResponse.fromMap,
      ),
      contentId: pulumi.decodeInput(map['contentId'], pulumi.decodeString),
      contentKind: pulumi.decodeInput(map['contentKind'], pulumi.decodeString),
      contentProductId: pulumi.decodeInput(
        map['contentProductId'],
        pulumi.decodeString,
      ),
      contentSchemaVersion: pulumi.decodeOptionalInput(
        map['contentSchemaVersion'],
        pulumi.decodeString,
      ),
      customVersion: pulumi.decodeOptionalInput(
        map['customVersion'],
        pulumi.decodeString,
      ),
      dependantTemplates: pulumi.decodeInput(
        map['dependantTemplates'],
        (value) =>
            pulumi.decodeObjectList(value, TemplatePropertiesResponse.fromMap),
      ),
      dependencies: pulumi.decodeOptionalObjectInput(
        map['dependencies'],
        MetadataDependenciesResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      firstPublishDate: pulumi.decodeOptionalInput(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      isDeprecated: pulumi.decodeInput(
        map['isDeprecated'],
        pulumi.decodeString,
      ),
      lastPublishDate: pulumi.decodeOptionalInput(
        map['lastPublishDate'],
        pulumi.decodeString,
      ),
      mainTemplate: pulumi.decodeOptionalInput(
        map['mainTemplate'],
        (value) => value,
      ),
      packageId: pulumi.decodeInput(map['packageId'], pulumi.decodeString),
      packageKind: pulumi.decodeOptionalInput(
        map['packageKind'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packageVersion: pulumi.decodeInput(
        map['packageVersion'],
        pulumi.decodeString,
      ),
      previewImages: pulumi.decodeOptionalInput(
        map['previewImages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewImagesDark: pulumi.decodeOptionalInput(
        map['previewImagesDark'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        MetadataSourceResponse.fromMap,
      ),
      support: pulumi.decodeOptionalObjectInput(
        map['support'],
        MetadataSupportResponse.fromMap,
      ),
      threatAnalysisTactics: pulumi.decodeOptionalInput(
        map['threatAnalysisTactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threatAnalysisTechniques: pulumi.decodeOptionalInput(
        map['threatAnalysisTechniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
