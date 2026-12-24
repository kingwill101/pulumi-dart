// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'favorite_type.dart';

/// {@template pulumi_applicationinsights_favorite_args_doc}
/// The set of arguments for Favorite.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_favorite_args_doc}
class const FavoriteArgs({
  /// Favorite category, as defined by the user at creation time.
  final pulumi.Input<String?>? category,

  /// Configuration of this particular favorite, which are driven by the Azure portal UX. Configuration data is a string containing valid JSON
  final pulumi.Input<String?>? config,

  /// The Id of a specific favorite defined in the Application Insights component
  final pulumi.Input<String?>? favoriteId,

  /// Enum indicating if this favorite definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  final pulumi.Input<FavoriteType?>? favoriteType,

  /// Flag denoting wether or not this favorite was generated from a template.
  final pulumi.Input<bool?>? isGeneratedFromTemplate,

  /// The user-defined name of the favorite.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,

  /// The source of the favorite definition.
  final pulumi.Input<String?>? sourceType,

  /// A list of 0 or more tags that are associated with this favorite definition
  final pulumi.Input<List<String>?>? tags,

  /// This instance's version of the data model. This can change as new features are added that can be marked favorite. Current examples include MetricsExplorer (ME) and Search.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'config': ?config,
      'favoriteId': ?favoriteId,
      'favoriteType': ?pulumi.Input.mapOptionalInputValue<FavoriteType, String>(
        favoriteType,
        (value) => value.wireValue,
      ),
      'isGeneratedFromTemplate': ?isGeneratedFromTemplate,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'sourceType': ?sourceType,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalInput(map['config'], pulumi.decodeString),
      favoriteId: pulumi.decodeOptionalInput(
        map['favoriteId'],
        pulumi.decodeString,
      ),
      favoriteType: pulumi.decodeEnumOptionalInput(
        map['favoriteType'],
        FavoriteType.fromValue,
      ),
      isGeneratedFromTemplate: pulumi.decodeOptionalInput(
        map['isGeneratedFromTemplate'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
