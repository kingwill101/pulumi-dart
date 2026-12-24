// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbIntegrationsResult({
  required final pulumi.Input<Map<String, String>> application,

  /// When the integration was created.
  required final pulumi.Input<String> created,

  /// Integration ID.
  required final pulumi.Input<String> id,

  /// Whether the user paused the integration.
  required final pulumi.Input<bool> isPaused,

  /// Name of the integration.
  required final pulumi.Input<String> name,

  /// Integration status.
  required final pulumi.Input<String> status,

  /// When the integration was last updated.
  required final pulumi.Input<String> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application': application,
      'created': created,
      'id': id,
      'isPaused': isPaused,
      'name': name,
      'status': status,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeInput(
        map['application'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isPaused: pulumi.decodeInput(map['isPaused'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeString),
    );
  }
}
