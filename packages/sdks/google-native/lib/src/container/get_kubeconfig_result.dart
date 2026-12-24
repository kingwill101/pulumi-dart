// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKubeconfig.
class const GetKubeconfigResult({final String? kubeconfig}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kubeconfig': ?kubeconfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeconfig: pulumi.decodeOptional(map['kubeconfig'], pulumi.decodeString),
    );
  }
}
