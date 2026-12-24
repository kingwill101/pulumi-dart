// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterCertificateAuthority({
  /// The base64 encoded certificate data required to communicate with your cluster. Add this to the `certificate-authority-data` section of the `kubeconfig` file for your cluster.
  required final pulumi.Input<String> data,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(data: pulumi.decodeInput(map['data'], pulumi.decodeString));
  }
}
