// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerMutualAuthentication({
  required final pulumi.Input<String> advertiseTrustStoreCaNames,
  required final pulumi.Input<bool> ignoreClientCertificateExpiry,
  required final pulumi.Input<String> mode,
  required final pulumi.Input<String> trustStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseTrustStoreCaNames': advertiseTrustStoreCaNames,
      'ignoreClientCertificateExpiry': ignoreClientCertificateExpiry,
      'mode': mode,
      'trustStoreArn': trustStoreArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseTrustStoreCaNames: pulumi.decodeInput(
        map['advertiseTrustStoreCaNames'],
        pulumi.decodeString,
      ),
      ignoreClientCertificateExpiry: pulumi.decodeInput(
        map['ignoreClientCertificateExpiry'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      trustStoreArn: pulumi.decodeInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
