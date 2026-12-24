// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata common to many entities in this API.
class const GoogleCloudApigeeV1EntityMetadataResponse({
  /// Time at which the API proxy was created, in milliseconds since epoch.
  required final pulumi.Input<String> createdAt,

  /// Time at which the API proxy was most recently modified, in milliseconds since epoch.
  required final pulumi.Input<String> lastModifiedAt,

  /// The type of entity described
  required final pulumi.Input<String> subType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'lastModifiedAt': lastModifiedAt,
      'subType': subType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      lastModifiedAt: pulumi.decodeInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      subType: pulumi.decodeInput(map['subType'], pulumi.decodeString),
    );
  }
}
