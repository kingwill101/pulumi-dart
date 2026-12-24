// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the blueprint. This field is readonly.
class const BlueprintStatusResponse({
  /// Last modified time of this blueprint definition.
  required final pulumi.Input<String> lastModified,

  /// Creation time of this blueprint definition.
  required final pulumi.Input<String> timeCreated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastModified': lastModified,
      'timeCreated': timeCreated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
    );
  }
}
