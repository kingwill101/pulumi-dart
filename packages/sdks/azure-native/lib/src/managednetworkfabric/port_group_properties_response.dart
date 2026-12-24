// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Port Group properties.
class const PortGroupPropertiesResponse({
  /// The name of the port group.
  final pulumi.Input<String?>? name,

  /// List of the ports that need to be matched.
  final pulumi.Input<List<String>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'ports': ?ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
