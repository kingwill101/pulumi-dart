// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterClusterCertificate({
  /// The HSM hardware certificate issued (signed) by AWS CloudHSM.
  required final pulumi.Input<String> awsHardwareCertificate,

  /// The cluster certificate issued (signed) by the issuing certificate authority (CA) of the cluster's owner.
  required final pulumi.Input<String> clusterCertificate,

  /// The certificate signing request (CSR). Available only in UNINITIALIZED state.
  required final pulumi.Input<String> clusterCsr,

  /// The HSM certificate issued (signed) by the HSM hardware.
  required final pulumi.Input<String> hsmCertificate,

  /// The HSM hardware certificate issued (signed) by the hardware manufacturer.
  /// The number of available cluster certificates may vary depending on state of the cluster.
  required final pulumi.Input<String> manufacturerHardwareCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsHardwareCertificate': awsHardwareCertificate,
      'clusterCertificate': clusterCertificate,
      'clusterCsr': clusterCsr,
      'hsmCertificate': hsmCertificate,
      'manufacturerHardwareCertificate': manufacturerHardwareCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsHardwareCertificate: pulumi.decodeInput(
        map['awsHardwareCertificate'],
        pulumi.decodeString,
      ),
      clusterCertificate: pulumi.decodeInput(
        map['clusterCertificate'],
        pulumi.decodeString,
      ),
      clusterCsr: pulumi.decodeInput(map['clusterCsr'], pulumi.decodeString),
      hsmCertificate: pulumi.decodeInput(
        map['hsmCertificate'],
        pulumi.decodeString,
      ),
      manufacturerHardwareCertificate: pulumi.decodeInput(
        map['manufacturerHardwareCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
