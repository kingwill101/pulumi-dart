// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFavorite.
class const GetFavoriteResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Favorite category, as defined by the user at creation time.
  final String? category,

  /// Configuration of this particular favorite, which are driven by the Azure portal UX. Configuration data is a string containing valid JSON
  final String? config,

  /// Internally assigned unique id of the favorite definition.
  final String? favoriteId,

  /// Enum indicating if this favorite definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  final String? favoriteType,

  /// Flag denoting wether or not this favorite was generated from a template.
  final bool? isGeneratedFromTemplate,

  /// The user-defined name of the favorite.
  final String? name,

  /// The source of the favorite definition.
  final String? sourceType,

  /// A list of 0 or more tags that are associated with this favorite definition
  final List<String>? tags,

  /// Date and time in UTC of the last modification that was made to this favorite definition.
  final String? timeModified,

  /// Unique user id of the specific user that owns this favorite.
  final String? userId,

  /// This instance's version of the data model. This can change as new features are added that can be marked favorite. Current examples include MetricsExplorer (ME) and Search.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'category': ?category,
      'config': ?config,
      'favoriteId': ?favoriteId,
      'favoriteType': ?favoriteType,
      'isGeneratedFromTemplate': ?isGeneratedFromTemplate,
      'name': ?name,
      'sourceType': ?sourceType,
      'tags': ?tags,
      'timeModified': ?timeModified,
      'userId': ?userId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      config: pulumi.decodeOptional(map['config'], pulumi.decodeString),
      favoriteId: pulumi.decodeOptional(map['favoriteId'], pulumi.decodeString),
      favoriteType: pulumi.decodeOptional(
        map['favoriteType'],
        pulumi.decodeString,
      ),
      isGeneratedFromTemplate: pulumi.decodeOptional(
        map['isGeneratedFromTemplate'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeModified: pulumi.decodeOptional(
        map['timeModified'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
