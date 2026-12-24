// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDiagnosticCategories.
class const GetDiagnosticCategoriesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of the supported log category groups of this resource to send to the destination.
  final List<String>? logCategoryGroups,

  /// A list of the supported log category types of this resource to send to the destination.
  final List<String>? logCategoryTypes,

  /// A list of the Metric Categories supported for this Resource.
  final List<String>? metrics,
  final String? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'logCategoryGroups': ?logCategoryGroups,
      'logCategoryTypes': ?logCategoryTypes,
      'metrics': ?metrics,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logCategoryGroups: pulumi.decodeOptional(
        map['logCategoryGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logCategoryTypes: pulumi.decodeOptional(
        map['logCategoryTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metrics: pulumi.decodeOptional(
        map['metrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
    );
  }
}
