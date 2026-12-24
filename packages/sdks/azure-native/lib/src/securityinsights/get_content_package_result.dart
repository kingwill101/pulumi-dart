// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author_response.dart';
import 'metadata_categories_response.dart';
import 'metadata_dependencies_response.dart';
import 'metadata_source_response.dart';
import 'metadata_support_response.dart';
import 'system_data_response.dart';

/// Result data returned by getContentPackage.
class const GetContentPackageResult({
  /// The author of the package
  final MetadataAuthorResponse? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The categories of the package
  final MetadataCategoriesResponse? categories,

  /// The content id of the package
  final String? contentId,

  /// The package kind
  final String? contentKind,

  /// Unique ID for the content. It should be generated based on the contentId, contentKind and the contentVersion of the package
  final String? contentProductId,

  /// The version of the content schema.
  final String? contentSchemaVersion,

  /// The support tier of the package
  final MetadataDependenciesResponse? dependencies,

  /// The description of the package
  final String? description,

  /// The display name of the package
  final String? displayName,

  /// Etag of the azure resource
  final String? etag,

  /// first publish date package item
  final String? firstPublishDate,

  /// the icon identifier. this id can later be fetched from the content metadata
  final String? icon,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Flag indicates if this template is deprecated
  final String? isDeprecated,

  /// Flag indicates if this package is among the featured list.
  final String? isFeatured,

  /// Flag indicates if this is a newly published package.
  final String? isNew,

  /// Flag indicates if this package is in preview.
  final String? isPreview,

  /// last publish date for the package item
  final String? lastPublishDate,

  /// The name of the resource
  final String? name,

  /// Providers for the package item
  final List<String>? providers,

  /// The publisher display name of the package
  final String? publisherDisplayName,

  /// The source of the package
  final MetadataSourceResponse? source,

  /// The support tier of the package
  final MetadataSupportResponse? support,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// the tactics the resource covers
  final List<String>? threatAnalysisTactics,

  /// the techniques the resource covers, these have to be aligned with the tactics being used
  final List<String>? threatAnalysisTechniques,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// the latest version number of the package
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'categories': ?categories?.toMap(),
      'contentId': ?contentId,
      'contentKind': ?contentKind,
      'contentProductId': ?contentProductId,
      'contentSchemaVersion': ?contentSchemaVersion,
      'dependencies': ?dependencies?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'firstPublishDate': ?firstPublishDate,
      'icon': ?icon,
      'id': ?id,
      'isDeprecated': ?isDeprecated,
      'isFeatured': ?isFeatured,
      'isNew': ?isNew,
      'isPreview': ?isPreview,
      'lastPublishDate': ?lastPublishDate,
      'name': ?name,
      'providers': ?providers,
      'publisherDisplayName': ?publisherDisplayName,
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
      contentKind: pulumi.decodeOptional(
        map['contentKind'],
        pulumi.decodeString,
      ),
      contentProductId: pulumi.decodeOptional(
        map['contentProductId'],
        pulumi.decodeString,
      ),
      contentSchemaVersion: pulumi.decodeOptional(
        map['contentSchemaVersion'],
        pulumi.decodeString,
      ),
      dependencies: pulumi.decodeNullableObject(
        map['dependencies'],
        MetadataDependenciesResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      firstPublishDate: pulumi.decodeOptional(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptional(map['icon'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeString,
      ),
      isFeatured: pulumi.decodeOptional(map['isFeatured'], pulumi.decodeString),
      isNew: pulumi.decodeOptional(map['isNew'], pulumi.decodeString),
      isPreview: pulumi.decodeOptional(map['isPreview'], pulumi.decodeString),
      lastPublishDate: pulumi.decodeOptional(
        map['lastPublishDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providers: pulumi.decodeOptional(
        map['providers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisherDisplayName: pulumi.decodeOptional(
        map['publisherDisplayName'],
        pulumi.decodeString,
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
