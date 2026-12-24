// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Guest OS Customization properties
class const GuestOSCustomizationResponse({
  /// List of dns servers to use
  final pulumi.Input<List<String>?>? dnsServers,

  /// Virtual Machine hostname
  final pulumi.Input<String?>? hostName,

  /// Password for login
  final pulumi.Input<String?>? password,

  /// id of customization policy
  final pulumi.Input<String?>? policyId,

  /// Username for login
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'hostName': ?hostName,
      'password': ?password,
      'policyId': ?policyId,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
