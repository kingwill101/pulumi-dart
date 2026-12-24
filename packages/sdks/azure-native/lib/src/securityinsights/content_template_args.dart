// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author.dart';
import 'metadata_categories.dart';
import 'metadata_dependencies.dart';
import 'metadata_source.dart';
import 'metadata_support.dart';

/// {@template pulumi_securityinsights_content_template_args_doc}
/// The set of arguments for ContentTemplate.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_content_template_args_doc}
class const ContentTemplateArgs({
  /// The creator of the content item.
  final pulumi.Input<MetadataAuthor?>? author,

  /// Categories for the item
  final pulumi.Input<MetadataCategories?>? categories,

  /// Static ID for the content.  Used to identify dependencies and content from solutions or community.  Hard-coded/static for out of the box content and solutions. Dynamic for user-created.  This is the resource name
  required final pulumi.Input<String> contentId,

  /// The kind of content the template is for.
  required final pulumi.Input<dynamic> contentKind,

  /// Unique ID for the content. It should be generated based on the contentId of the package, contentId of the template, contentKind of the template and the contentVersion of the template
  required final pulumi.Input<String> contentProductId,

  /// Schema version of the content. Can be used to distinguish between different flow based on the schema version
  final pulumi.Input<String?>? contentSchemaVersion,

  /// The custom version of the content. A optional free text
  final pulumi.Input<String?>? customVersion,

  /// Dependencies for the content item, what other content items it requires to work.  Can describe more complex dependencies using a recursive/nested structure. For a single dependency an id/kind/version can be supplied or operator/criteria for complex formats.
  final pulumi.Input<MetadataDependencies?>? dependencies,

  /// The display name of the template
  required final pulumi.Input<String> displayName,

  /// first publish date content item
  final pulumi.Input<String?>? firstPublishDate,

  /// the icon identifier. this id can later be fetched from the content metadata
  final pulumi.Input<String?>? icon,

  /// last publish date for the content item
  final pulumi.Input<String?>? lastPublishDate,

  /// The JSON of the ARM template to deploy active content. Expandable.
  final pulumi.Input<dynamic>? mainTemplate,

  /// the package Id contains this template
  required final pulumi.Input<String> packageId,

  /// the packageKind of the package contains this template
  final pulumi.Input<dynamic>? packageKind,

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

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Source of the content.  This is where/how it was created.
  required final pulumi.Input<MetadataSource> source,

  /// Support information for the template - type, name, contact information
  final pulumi.Input<MetadataSupport?>? support,

  /// template Id
  final pulumi.Input<String?>? templateId,

  /// the tactics the resource covers
  final pulumi.Input<List<String>?>? threatAnalysisTactics,

  /// the techniques the resource covers, these have to be aligned with the tactics being used
  final pulumi.Input<List<String>?>? threatAnalysisTechniques,

  /// Version of the content.  Default and recommended format is numeric (e.g. 1, 1.0, 1.0.0, 1.0.0.0), following ARM metadata best practices.  Can also be any string, but then we cannot guarantee any version checks
  required final pulumi.Input<String> version,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataAuthor,
            Map<String, dynamic>
          >(author, (value) => value.toMap()),
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataCategories,
            Map<String, dynamic>
          >(categories, (value) => value.toMap()),
      'contentId': contentId,
      'contentKind': contentKind,
      'contentProductId': contentProductId,
      'contentSchemaVersion': ?contentSchemaVersion,
      'customVersion': ?customVersion,
      'dependencies':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataDependencies,
            Map<String, dynamic>
          >(dependencies, (value) => value.toMap()),
      'displayName': displayName,
      'firstPublishDate': ?firstPublishDate,
      'icon': ?icon,
      'lastPublishDate': ?lastPublishDate,
      'mainTemplate': ?mainTemplate,
      'packageId': packageId,
      'packageKind': ?packageKind,
      'packageName': ?packageName,
      'packageVersion': packageVersion,
      'previewImages': ?previewImages,
      'previewImagesDark': ?previewImagesDark,
      'providers': ?providers,
      'resourceGroupName': resourceGroupName,
      'source':
          pulumi.Input.mapInputValue<MetadataSource, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
      'support':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataSupport,
            Map<String, dynamic>
          >(support, (value) => value.toMap()),
      'templateId': ?templateId,
      'threatAnalysisTactics': ?threatAnalysisTactics,
      'threatAnalysisTechniques': ?threatAnalysisTechniques,
      'version': version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalObjectInput(
        map['author'],
        MetadataAuthor.fromMap,
      ),
      categories: pulumi.decodeOptionalObjectInput(
        map['categories'],
        MetadataCategories.fromMap,
      ),
      contentId: pulumi.decodeInput(map['contentId'], pulumi.decodeString),
      contentKind: pulumi.decodeInput(map['contentKind'], (value) => value),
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
      dependencies: pulumi.decodeOptionalObjectInput(
        map['dependencies'],
        MetadataDependencies.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      firstPublishDate: pulumi.decodeOptionalInput(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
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
        (value) => value,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(map['source'], MetadataSource.fromMap),
      support: pulumi.decodeOptionalObjectInput(
        map['support'],
        MetadataSupport.fromMap,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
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
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
