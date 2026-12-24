// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SingleQueryResultResponse({
  /// Describes what is the signature enforces
  final pulumi.Input<String?>? description,

  /// Describes the list of destination ports related to this signature
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Describes in which direction signature is being enforced: 0 - OutBound, 1 - InBound, 2 - Any, 3 - Internal, 4 - InternalOutbound, 5 - InternalInbound
  final pulumi.Input<int?>? direction,

  /// Describes the groups the signature belongs to
  final pulumi.Input<String?>? group,

  /// Describes if this override is inherited from base policy or not
  final pulumi.Input<bool?>? inheritedFromParentPolicy,

  /// Describes the last updated time of the signature (provided from 3rd party vendor)
  final pulumi.Input<String?>? lastUpdated,

  /// The current mode enforced, 0 - Disabled, 1 - Alert, 2 -Deny
  final pulumi.Input<int?>? mode,

  /// Describes the protocol the signatures is being enforced in
  final pulumi.Input<String?>? protocol,

  /// Describes the severity of signature: 1 - High, 2 - Medium, 3 - Low
  final pulumi.Input<int?>? severity,

  /// The ID of the signature
  final pulumi.Input<int?>? signatureId,

  /// Describes the list of source ports related to this signature
  final pulumi.Input<List<String>?>? sourcePorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationPorts': ?destinationPorts,
      'direction': ?direction,
      'group': ?group,
      'inheritedFromParentPolicy': ?inheritedFromParentPolicy,
      'lastUpdated': ?lastUpdated,
      'mode': ?mode,
      'protocol': ?protocol,
      'severity': ?severity,
      'signatureId': ?signatureId,
      'sourcePorts': ?sourcePorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptionalInput(map['direction'], pulumi.decodeInt),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      inheritedFromParentPolicy: pulumi.decodeOptionalInput(
        map['inheritedFromParentPolicy'],
        pulumi.decodeBool,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
      signatureId: pulumi.decodeOptionalInput(
        map['signatureId'],
        pulumi.decodeInt,
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
