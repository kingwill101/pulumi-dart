// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_security_perimeter_link_args_doc}
/// Arguments for getNetworkSecurityPerimeterLink.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_security_perimeter_link_args_doc}
class const GetNetworkSecurityPerimeterLinkArgs({
  /// The name of the NSP link.
  required final pulumi.Input<String> linkName,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkName': linkName,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkName: pulumi.decodeInput(map['linkName'], pulumi.decodeString),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
