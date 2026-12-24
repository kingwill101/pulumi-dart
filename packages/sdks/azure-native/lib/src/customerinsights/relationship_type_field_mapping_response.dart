// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Map a field of profile to its corresponding StrongId in Related Profile.
class const RelationshipTypeFieldMappingResponse({
  /// Specifies the fieldName in profile.
  required final pulumi.Input<String> profileFieldName,

  /// Specifies the KeyProperty (from StrongId) of the related profile.
  required final pulumi.Input<String> relatedProfileKeyProperty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileFieldName': profileFieldName,
      'relatedProfileKeyProperty': relatedProfileKeyProperty,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileFieldName: pulumi.decodeInput(
        map['profileFieldName'],
        pulumi.decodeString,
      ),
      relatedProfileKeyProperty: pulumi.decodeInput(
        map['relatedProfileKeyProperty'],
        pulumi.decodeString,
      ),
    );
  }
}
