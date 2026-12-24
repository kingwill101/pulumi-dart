// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WireGroupWireEndpoint({
  /// (Output)
  final pulumi.Input<String?>? interconnect,

  /// (Output)
  final pulumi.Input<int?>? vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interconnect': ?interconnect,
      'vlanTag': ?vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnect: pulumi.decodeOptionalInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      vlanTag: pulumi.decodeOptionalInput(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
