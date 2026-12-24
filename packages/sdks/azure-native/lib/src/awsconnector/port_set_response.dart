// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of PortSet
class const PortSetResponse({
  /// Property definition
  final pulumi.Input<List<String>?>? definition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'definition': ?definition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeOptionalInput(
        map['definition'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
