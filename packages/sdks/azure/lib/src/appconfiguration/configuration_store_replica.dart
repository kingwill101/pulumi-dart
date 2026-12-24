// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationStoreReplica({
  /// The URL of the App Configuration Replica.
  final pulumi.Input<String?>? endpoint,

  /// The ID of the Access Key.
  final pulumi.Input<String?>? id,

  /// Specifies the supported Azure location where the replica exists.
  required final pulumi.Input<String> location,

  /// Specifies the name of the replica.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'id': ?id,
      'location': location,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
