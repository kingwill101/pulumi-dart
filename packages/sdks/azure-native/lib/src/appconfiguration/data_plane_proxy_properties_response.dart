// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data plane proxy settings for a configuration store.
class const DataPlaneProxyPropertiesResponse({
  /// The data plane proxy authentication mode. This property manages the authentication mode of request to the data plane resources.
  final pulumi.Input<String?>? authenticationMode,

  /// The data plane proxy private link delegation. This property manages if a request from delegated Azure Resource Manager (ARM) private link is allowed when the data plane resource requires private link.
  final pulumi.Input<String?>? privateLinkDelegation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'privateLinkDelegation': ?privateLinkDelegation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      privateLinkDelegation: pulumi.decodeOptionalInput(
        map['privateLinkDelegation'],
        pulumi.decodeString,
      ),
    );
  }
}
