// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_author.dart';
import 'metadata_category.dart';
import 'metadata_source.dart';
import 'metadata_support.dart';

/// {@template pulumi_sentinel_metadata_metadata_args_doc}
/// The set of arguments for Metadata.
/// {@endtemplate}
/// {@macro pulumi_sentinel_metadata_metadata_args_doc}
class const MetadataArgs({
  /// An `author` blocks as defined below.
  final pulumi.Input<MetadataAuthor?>? author,

  /// A `category` block as defined below.
  final pulumi.Input<MetadataCategory?>? category,

  /// The ID of the content. Used to identify dependencies and content from solutions or community.
  required final pulumi.Input<String> contentId,

  /// Schema version of the content. Can be used to distinguish between flow based on the schema version.
  final pulumi.Input<String?>? contentSchemaVersion,

  /// The Custom version of the content.
  final pulumi.Input<String?>? customVersion,

  /// A JSON formatted `dependency` block as defined below. Dependency for the content item, what other content items it requires to work.
  final pulumi.Input<String?>? dependency,

  /// The first publish date of solution content item.
  final pulumi.Input<String?>? firstPublishDate,

  /// The ID of the icon, this id can be fetched from the solution template.
  final pulumi.Input<String?>? iconId,

  /// The kind of content the metadata is for. Possible values are `AnalyticsRule`, `AnalyticsRuleTemplate`, `AutomationRule`, `AzureFunction`, `DataConnector`, `DataType`, `HuntingQuery`, `InvestigationQuery`, `LogicAppsCustomConnector`, `Parser`, `Playbook`, `PlaybookTemplate`, `Solution`, `Watchlist`, `WatchlistTemplate`, `Workbook` and `WorkbookTemplate`.
  required final pulumi.Input<String> kind,

  /// The last publish date of solution content item.
  final pulumi.Input<String?>? lastPublishDate,

  /// The name which should be used for this Sentinel Metadata. Changing this forces a new Sentinel Metadata to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the parent resource ID of the content item, which the metadata belongs to.
  required final pulumi.Input<String> parentId,

  /// Specifies a list of preview image file names. These will be taken from solution artifacts.
  final pulumi.Input<List<String>?>? previewImages,

  /// Specifies a list of preview image file names used for dark theme. These will be taken from solution artifacts.
  final pulumi.Input<List<String>?>? previewImagesDarks,

  /// Specifies a list of providers for the solution content item.
  final pulumi.Input<List<String>?>? providers,

  /// A `source` block as defined below.
  final pulumi.Input<MetadataSource?>? source,

  /// A `support` block as defined below.
  final pulumi.Input<MetadataSupport?>? support,

  /// Specifies a list of tactics the resource covers. Possible values are `Reconnaissance`, `ResourceDevelopment`, `InitialAccess`, `Execution`, `Persistence`, `PrivilegeEscalation`, `DefenseEvasion`, `CredentialAccess`, `Discovery`, `LateralMovement`, `Collection`, `CommandAndControl`, `Exfiltration`, `Impact`, `ImpairProcessControl` and `InhibitResponseFunction`.
  final pulumi.Input<List<String>?>? threatAnalysisTactics,

  /// Specifies a list of techniques the resource covers.
  final pulumi.Input<List<String>?>? threatAnalysisTechniques,

  /// Version of the content.
  final pulumi.Input<String?>? version,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Sentinel Metadata to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataAuthor,
            Map<String, dynamic>
          >(author, (value) => value.toMap()),
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
      'contentId': contentId,
      'contentSchemaVersion': ?contentSchemaVersion,
      'customVersion': ?customVersion,
      'dependency': ?dependency,
      'firstPublishDate': ?firstPublishDate,
      'iconId': ?iconId,
      'kind': kind,
      'lastPublishDate': ?lastPublishDate,
      'name': ?name,
      'parentId': parentId,
      'previewImages': ?previewImages,
      'previewImagesDarks': ?previewImagesDarks,
      'providers': ?providers,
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
      'version': ?version,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalObjectInput(
        map['author'],
        MetadataAuthor.fromMap,
      ),
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        MetadataCategory.fromMap,
      ),
      contentId: pulumi.decodeInput(map['contentId'], pulumi.decodeString),
      contentSchemaVersion: pulumi.decodeOptionalInput(
        map['contentSchemaVersion'],
        pulumi.decodeString,
      ),
      customVersion: pulumi.decodeOptionalInput(
        map['customVersion'],
        pulumi.decodeString,
      ),
      dependency: pulumi.decodeOptionalInput(
        map['dependency'],
        pulumi.decodeString,
      ),
      firstPublishDate: pulumi.decodeOptionalInput(
        map['firstPublishDate'],
        pulumi.decodeString,
      ),
      iconId: pulumi.decodeOptionalInput(map['iconId'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lastPublishDate: pulumi.decodeOptionalInput(
        map['lastPublishDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
      previewImages: pulumi.decodeOptionalInput(
        map['previewImages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewImagesDarks: pulumi.decodeOptionalInput(
        map['previewImagesDarks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
