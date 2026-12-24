// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterCertificate({
  /// The HSM hardware certificate issued (signed) by AWS CloudHSM.
  final pulumi.Input<String?>? awsHardwareCertificate,

  /// The cluster certificate issued (signed) by the issuing certificate authority (CA) of the cluster's owner.
  final pulumi.Input<String?>? clusterCertificate,

  /// The certificate signing request (CSR). Available only in `UNINITIALIZED` state after an HSM instance is added to the cluster.
  final pulumi.Input<String?>? clusterCsr,

  /// The HSM certificate issued (signed) by the HSM hardware.
  final pulumi.Input<String?>? hsmCertificate,

  /// The HSM hardware certificate issued (signed) by the hardware manufacturer.
  final pulumi.Input<String?>? manufacturerHardwareCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsHardwareCertificate': ?awsHardwareCertificate,
      'clusterCertificate': ?clusterCertificate,
      'clusterCsr': ?clusterCsr,
      'hsmCertificate': ?hsmCertificate,
      'manufacturerHardwareCertificate': ?manufacturerHardwareCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsHardwareCertificate: pulumi.decodeOptionalInput(
        map['awsHardwareCertificate'],
        pulumi.decodeString,
      ),
      clusterCertificate: pulumi.decodeOptionalInput(
        map['clusterCertificate'],
        pulumi.decodeString,
      ),
      clusterCsr: pulumi.decodeOptionalInput(
        map['clusterCsr'],
        pulumi.decodeString,
      ),
      hsmCertificate: pulumi.decodeOptionalInput(
        map['hsmCertificate'],
        pulumi.decodeString,
      ),
      manufacturerHardwareCertificate: pulumi.decodeOptionalInput(
        map['manufacturerHardwareCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
