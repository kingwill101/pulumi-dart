// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectGroupInterconnect({
  /// The URL of an Interconnect in this group. All Interconnects in the group are unique.
  final pulumi.Input<String?>? interconnect,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interconnect': ?interconnect, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnect: pulumi.decodeOptionalInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
