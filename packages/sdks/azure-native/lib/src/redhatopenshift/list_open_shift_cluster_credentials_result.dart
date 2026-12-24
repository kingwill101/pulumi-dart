// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listOpenShiftClusterCredentials.
class const ListOpenShiftClusterCredentialsResult({
  /// The password for the kubeadmin user.
  final String? kubeadminPassword,

  /// The username for the kubeadmin user.
  final String? kubeadminUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeadminPassword': ?kubeadminPassword,
      'kubeadminUsername': ?kubeadminUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeadminPassword: pulumi.decodeOptional(
        map['kubeadminPassword'],
        pulumi.decodeString,
      ),
      kubeadminUsername: pulumi.decodeOptional(
        map['kubeadminUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
