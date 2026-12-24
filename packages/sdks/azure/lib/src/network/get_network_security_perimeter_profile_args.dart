// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_security_perimeter_profile_get_network_security_perimeter_profile_args_doc}
/// Arguments for getNetworkSecurityPerimeterProfile.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_security_perimeter_profile_get_network_security_perimeter_profile_args_doc}
class const GetNetworkSecurityPerimeterProfileArgs({
  /// The name of this Network Security Perimeter Profile.
  required final pulumi.Input<String> name,

  /// The ID of the Network Security Perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'networkSecurityPerimeterId': networkSecurityPerimeterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityPerimeterId: pulumi.decodeInput(
        map['networkSecurityPerimeterId'],
        pulumi.decodeString,
      ),
    );
  }
}
