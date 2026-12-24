// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationStoreReplica({
  /// The URL of the App Configuration Replica.
  required final pulumi.Input<String> endpoint,

  /// The ID of the Access Key.
  required final pulumi.Input<String> id,

  /// The supported Azure location where the App Configuration Replica exists.
  required final pulumi.Input<String> location,

  /// The Name of this App Configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'id': id,
      'location': location,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
