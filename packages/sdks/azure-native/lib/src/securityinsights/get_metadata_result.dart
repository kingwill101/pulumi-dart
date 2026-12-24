// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author_response.dart';
import 'metadata_categories_response.dart';
import 'metadata_dependencies_response.dart';
import 'metadata_source_response.dart';
import 'metadata_support_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMetadata.
class const GetMetadataResult({
  /// The creator of the content item.
  final MetadataAuthorResponse? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Categories for the solution content item
  final MetadataCategoriesResponse? categories,

  /// Static ID for the content.  Used to identify dependencies and content from solutions or community.  Hard-coded/static for out of the box content and solutions. Dynamic for user-created.  This is the resource name
  final String? contentId,

  /// Schema version of the content. Can be used to distinguish between different flow based on the schema version
  final String? contentSchemaVersion,

  /// The custom version of the content. A optional free text
  final String? customVersion,

  /// Dependencies for the content item, what other content items it requires to work.  Can describe more complex dependencies using a recursive/nested structure. For a single dependency an id/kind/version can be supplied or operator/criteria for complex formats.
  final MetadataDependenciesResponse? dependencies,

  /// Etag of the azure resource
  final String? etag,

  /// first publish date solution content item
  final String? firstPublishDate,

  /// the icon identifier. this id can later be fetched from the solution template
  final String? icon,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The kind of content the metadata is for.
  final String? kind,

  /// last publish date for the solution content item
  final String? lastPublishDate,

  /// The name of the resource
  final String? name,

  /// Full parent resource ID of the content item the metadata is for.  This is the full resource ID including the scope (subscription and resource group)
  final String? parentId,

  /// preview image file names. These will be taken from the solution artifacts
  final List<String>? previewImages,

  /// preview image file names. These will be taken from the solution artifacts. used for dark theme support
  final List<String>? previewImagesDark,

  /// Providers for the solution content item
  final List<String>? providers,

  /// Source of the content.  This is where/how it was created.
  final MetadataSourceResponse? source,

  /// Support information for the metadata - type, name, contact information
  final MetadataSupportResponse? support,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// the tactics the resource covers
  final List<String>? threatAnalysisTactics,

  /// the techniques the resource covers, these have to be aligned with the tactics being used
  final List<String>? threatAnalysisTechniques,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the content.  Default and recommended format is numeric (e.g. 1, 1.0, 1.0.0, 1.0.0.0), following ARM template best practices.  Can also be any string, but then we cannot guarantee any version checks
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'categories': ?categories?.toMap(),
      'contentId': ?contentId,
      'contentSchemaVersion': ?contentSchemaVersion,
      'customVersion': ?customVersion,
      'dependencies': ?dependencies?.toMap(),
      'etag': ?etag,
      'firstPublishDate': ?firstPublishDate,
      'icon': ?icon,
      'id': ?id,
      'kind': ?kind,
      'lastPublishDate': ?lastPublishDate,
      'name': ?name,
      'parentId': ?parentId,
      'previewImages': ?previewImages,
      'previewImagesDark': ?previewImagesDark,
      'providers': ?providers,
      'source': ?source?.toMap(),
      'support': ?support?.toMap(),
      'systemData': ?systemData?.toMap(),
      'threatAnalysisTactics': ?threatAnalysisTactics,
      'threatAnalysisTechniques': ?threatAnalysisTechniques,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeNullableObject(
        map['author'],
        MetadataAuthorResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      categories: pulumi.decodeNullableObject(
        map['categories'],
        MetadataCategoriesResponse.fromMap,
      ),
      contentId: pulumi.decodeOptional(map['contentId'], pulumi.decodeString),
      contentSchemaVersion: pulumi.decodeOptional(
        map['contentSchemaVersion'],
        pulumi.decodeString,
      ),
      customVersion: pulumi.decodeOptional(
        map['customVersion'],
        pulumi.decodeString,
      ),
      dependencies: pulumi.decodeNullableObject(
        map['dependencies'],
        MetadataDependenciesResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      firstPublishDate: pulumi.decodeOptional(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptional(map['icon'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastPublishDate: pulumi.decodeOptional(
        map['lastPublishDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
      previewImages: pulumi.decodeOptional(
        map['previewImages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewImagesDark: pulumi.decodeOptional(
        map['previewImagesDark'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providers: pulumi.decodeOptional(
        map['providers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        MetadataSourceResponse.fromMap,
      ),
      support: pulumi.decodeNullableObject(
        map['support'],
        MetadataSupportResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      threatAnalysisTactics: pulumi.decodeOptional(
        map['threatAnalysisTactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threatAnalysisTechniques: pulumi.decodeOptional(
        map['threatAnalysisTechniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
