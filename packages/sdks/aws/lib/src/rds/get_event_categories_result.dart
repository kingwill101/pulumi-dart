// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventCategories.
class const GetEventCategoriesResult({
  /// List of the event categories.
  final List<String>? eventCategories,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventCategories': ?eventCategories,
      'id': ?id,
      'region': ?region,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventCategories: pulumi.decodeOptional(
        map['eventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
    );
  }
}
