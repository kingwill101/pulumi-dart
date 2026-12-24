// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of management server
class const ManagementServerPropertiesResponse({
  /// Management server Fully Qualified Domain Name.
  required final pulumi.Input<String> fqdn,

  /// Management server health state.
  required final pulumi.Input<String> healthState,

  /// Management server Name
  required final pulumi.Input<String> serverName,

  /// Represent whether the Server is a Management Server and/or Web Console Server.
  required final pulumi.Input<String> serverRoles,

  /// Azure VM Resource Id of the Management server.
  required final pulumi.Input<String> vmResId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': fqdn,
      'healthState': healthState,
      'serverName': serverName,
      'serverRoles': serverRoles,
      'vmResId': vmResId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      healthState: pulumi.decodeInput(map['healthState'], pulumi.decodeString),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      serverRoles: pulumi.decodeInput(map['serverRoles'], pulumi.decodeString),
      vmResId: pulumi.decodeInput(map['vmResId'], pulumi.decodeString),
    );
  }
}
