// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolAutoConfigNodeKubeletConfig({
  /// Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`.
  required final pulumi.Input<String> insecureKubeletReadonlyPortEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insecureKubeletReadonlyPortEnabled': insecureKubeletReadonlyPortEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insecureKubeletReadonlyPortEnabled: pulumi.decodeInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
