// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerTypesServerTypeLocation({
  /// Whether the Server Type is temporarily unavailable in this Location.
  required final pulumi.Input<bool> available,

  /// Date of the Server Type deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// ID of the Location.
  required final pulumi.Input<int> id,

  /// Whether the Server Type is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// Name of the Location.
  required final pulumi.Input<String> name,

  /// Whether the Server Type is recommended in this Location.
  required final pulumi.Input<bool> recommended,

  /// Date of the Server Type removal. After this date, the Server Type cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'deprecationAnnounced': deprecationAnnounced,
      'id': id,
      'isDeprecated': isDeprecated,
      'name': name,
      'recommended': recommended,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recommended: pulumi.decodeInput(map['recommended'], pulumi.decodeBool),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
