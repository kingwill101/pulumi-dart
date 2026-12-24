// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CircuitMetadataMapResponse({
  /// Link to the Express Route circuit
  final pulumi.Input<String?>? link,

  /// Peering location of the Express Route Circuit
  final pulumi.Input<String?>? location,

  /// Express Route Circuit Name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'link': ?link,
      'location': ?location,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      link: pulumi.decodeOptionalInput(map['link'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
