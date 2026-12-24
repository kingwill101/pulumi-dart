// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PerimeterBasedAccessRuleResponse({
  /// NSP id in the ARM id format.
  required final pulumi.Input<String> id,

  /// Location of the NSP supplied.
  required final pulumi.Input<String> location,

  /// Resource guid of the NSP supplied.
  required final pulumi.Input<String> perimeterGuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'location': location,
      'perimeterGuid': perimeterGuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      perimeterGuid: pulumi.decodeInput(
        map['perimeterGuid'],
        pulumi.decodeString,
      ),
    );
  }
}
