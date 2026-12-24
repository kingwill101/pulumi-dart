// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTriggerSchedules.
class const GetTriggerSchedulesResult({
  final String? dataFactoryId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of trigger schedule names available in this Azure Data Factory.
  final List<String>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFactoryId': ?dataFactoryId,
      'id': ?id,
      'items': ?items,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFactoryId: pulumi.decodeOptional(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
