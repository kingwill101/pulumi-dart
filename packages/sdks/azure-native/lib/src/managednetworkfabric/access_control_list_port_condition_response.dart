// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the port condition that needs to be matched.
class const AccessControlListPortConditionResponse({
  /// List of protocol flags that need to be matched. Example: established | initial | &lt;List-of-TCP-flags&gt;. List of eligible TCP Flags are ack, fin, not-ack, not-fin, not-psh, not-rst, not-syn, not-urg, psh, rst, syn, urg
  final pulumi.Input<List<String>?>? flags,

  /// Layer4 protocol type that needs to be matched.
  required final pulumi.Input<String> layer4Protocol,

  /// List of the port Group Names that need to be matched.
  final pulumi.Input<List<String>?>? portGroupNames,

  /// Port type that needs to be matched.
  final pulumi.Input<String?>? portType,

  /// List of the Ports that need to be matched.
  final pulumi.Input<List<String>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flags': ?flags,
      'layer4Protocol': layer4Protocol,
      'portGroupNames': ?portGroupNames,
      'portType': ?portType,
      'ports': ?ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flags: pulumi.decodeOptionalInput(
        map['flags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Protocol: pulumi.decodeInput(
        map['layer4Protocol'],
        pulumi.decodeString,
      ),
      portGroupNames: pulumi.decodeOptionalInput(
        map['portGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      portType: pulumi.decodeOptionalInput(
        map['portType'],
        pulumi.decodeString,
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
