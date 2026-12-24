// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WireGroupTopologyEndpoint({
  /// (Output)
  final pulumi.Input<String?>? city,

  /// (Output)
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'city': ?city, 'label': ?label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}
