// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionAssignmentProperties({
  /// (Output)
  /// Credential store alias.
  final pulumi.Input<String?>? alias,

  /// The GoldengateConnection resource to be assigned.
  /// Format:
  /// projects/{project}/locations/{location}/goldengateConnections/{goldengate_connection}
  required final pulumi.Input<String> goldengateConnection,

  /// The GoldenGateDeployment to assign the connection to.
  /// Format:
  /// projects/{project}/locations/{location}/goldengateDeployments/{goldengate_deployment}
  required final pulumi.Input<String> goldengateDeployment,

  /// (Output)
  /// The
  /// [OCID](https://docs.cloud.oracle.com/Content/General/Concepts/identifiers.htm)
  /// of the connection assignment being referenced.
  final pulumi.Input<String?>? ocid,

  /// (Output)
  /// The lifecycle state of the connection assignment.
  /// Possible values:
  /// CREATING
  /// ACTIVE
  /// FAILED
  /// UPDATING
  /// DELETING
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'goldengateConnection': goldengateConnection,
      'goldengateDeployment': goldengateDeployment,
      'ocid': ?ocid,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      goldengateConnection: pulumi.decodeInput(
        map['goldengateConnection'],
        pulumi.decodeString,
      ),
      goldengateDeployment: pulumi.decodeInput(
        map['goldengateDeployment'],
        pulumi.decodeString,
      ),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
