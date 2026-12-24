// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author.dart';
import 'metadata_categories.dart';
import 'metadata_dependencies.dart';
import 'metadata_source.dart';
import 'metadata_support.dart';

/// {@template pulumi_securityinsights_content_package_args_doc}
/// The set of arguments for ContentPackage.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_content_package_args_doc}
class const ContentPackageArgs({
  /// The author of the package
  final pulumi.Input<MetadataAuthor?>? author,

  /// The categories of the package
  final pulumi.Input<MetadataCategories?>? categories,

  /// The content id of the package
  required final pulumi.Input<String> contentId,

  /// The package kind
  required final pulumi.Input<dynamic> contentKind,

  /// Unique ID for the content. It should be generated based on the contentId, contentKind and the contentVersion of the package
  required final pulumi.Input<String> contentProductId,

  /// The version of the content schema.
  final pulumi.Input<String?>? contentSchemaVersion,

  /// The support tier of the package
  final pulumi.Input<MetadataDependencies?>? dependencies,

  /// The description of the package
  final pulumi.Input<String?>? description,

  /// The display name of the package
  required final pulumi.Input<String> displayName,

  /// first publish date package item
  final pulumi.Input<String?>? firstPublishDate,

  /// the icon identifier. this id can later be fetched from the content metadata
  final pulumi.Input<String?>? icon,

  /// Flag indicates if this template is deprecated
  final pulumi.Input<dynamic>? isDeprecated,

  /// Flag indicates if this package is among the featured list.
  final pulumi.Input<dynamic>? isFeatured,

  /// Flag indicates if this is a newly published package.
  final pulumi.Input<dynamic>? isNew,

  /// Flag indicates if this package is in preview.
  final pulumi.Input<dynamic>? isPreview,

  /// last publish date for the package item
  final pulumi.Input<String?>? lastPublishDate,

  /// package Id
  final pulumi.Input<String?>? packageId,

  /// Providers for the package item
  final pulumi.Input<List<String>?>? providers,

  /// The publisher display name of the package
  final pulumi.Input<String?>? publisherDisplayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The source of the package
  final pulumi.Input<MetadataSource?>? source,

  /// The support tier of the package
  final pulumi.Input<MetadataSupport?>? support,

  /// the tactics the resource covers
  final pulumi.Input<List<String>?>? threatAnalysisTactics,

  /// the techniques the resource covers, these have to be aligned with the tactics being used
  final pulumi.Input<List<String>?>? threatAnalysisTechniques,

  /// the latest version number of the package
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
      'dependencies':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataDependencies,
            Map<String, dynamic>
          >(dependencies, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'firstPublishDate': ?firstPublishDate,
      'icon': ?icon,
      'isDeprecated': ?isDeprecated,
      'isFeatured': ?isFeatured,
      'isNew': ?isNew,
      'isPreview': ?isPreview,
      'lastPublishDate': ?lastPublishDate,
      'packageId': ?packageId,
      'providers': ?providers,
      'publisherDisplayName': ?publisherDisplayName,
      'resourceGroupName': resourceGroupName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'support':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataSupport,
            Map<String, dynamic>
          >(support, (value) => value.toMap()),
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
      dependencies: pulumi.decodeOptionalObjectInput(
        map['dependencies'],
        MetadataDependencies.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      firstPublishDate: pulumi.decodeOptionalInput(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      isDeprecated: pulumi.decodeOptionalInput(
        map['isDeprecated'],
        (value) => value,
      ),
      isFeatured: pulumi.decodeOptionalInput(
        map['isFeatured'],
        (value) => value,
      ),
      isNew: pulumi.decodeOptionalInput(map['isNew'], (value) => value),
      isPreview: pulumi.decodeOptionalInput(map['isPreview'], (value) => value),
      lastPublishDate: pulumi.decodeOptionalInput(
        map['lastPublishDate'],
        pulumi.decodeString,
      ),
      packageId: pulumi.decodeOptionalInput(
        map['packageId'],
        pulumi.decodeString,
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisherDisplayName: pulumi.decodeOptionalInput(
        map['publisherDisplayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        MetadataSource.fromMap,
      ),
      support: pulumi.decodeOptionalObjectInput(
        map['support'],
        MetadataSupport.fromMap,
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
