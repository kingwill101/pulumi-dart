// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMware MigrateAgent model custom properties.
class const VMwareMigrateAgentModelCustomPropertiesResponse({
  /// Gets or sets the friendly name of the,of the MigrateAgent fabric.
  final pulumi.Input<String?>? fabricFriendlyName,

  /// Gets or sets the instance type.
  /// Expected value is 'VMwareMigrateAgentModelCustomProperties'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the master Site Id of the Migrate Agent.
  final pulumi.Input<String?>? vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricFriendlyName': ?fabricFriendlyName,
      'instanceType': instanceType,
      'vmwareSiteId': ?vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricFriendlyName: pulumi.decodeOptionalInput(
        map['fabricFriendlyName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      vmwareSiteId: pulumi.decodeOptionalInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
