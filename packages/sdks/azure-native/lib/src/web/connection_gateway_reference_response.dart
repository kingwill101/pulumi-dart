// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The gateway installation reference
class const ConnectionGatewayReferenceResponse({
  /// Resource reference id
  final pulumi.Input<String?>? id,

  /// Resource reference location
  final pulumi.Input<String?>? location,

  /// Resource reference name
  final pulumi.Input<String?>? name,

  /// Resource reference type
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
