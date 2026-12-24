// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hyper-V host details.
class const HyperVHostDetailsResponse({
  /// The Hyper-V host Id.
  required final pulumi.Input<String> id,

  /// The Mars agent version.
  required final pulumi.Input<String> marsAgentVersion,

  /// The Hyper-V host name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'marsAgentVersion': marsAgentVersion,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      marsAgentVersion: pulumi.decodeInput(
        map['marsAgentVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
