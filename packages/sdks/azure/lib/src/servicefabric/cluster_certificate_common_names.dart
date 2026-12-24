// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_certificate_common_names_common_name.dart';

class const ClusterCertificateCommonNames({
  /// A `commonNames` block as defined below.
  required final pulumi.Input<List<ClusterCertificateCommonNamesCommonName>>
  commonNames,

  /// The X509 Store where the Certificate Exists, such as `My`.
  required final pulumi.Input<String> x509StoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonNames':
          pulumi.Input.mapInputValue<
            List<ClusterCertificateCommonNamesCommonName>,
            List<Map<String, dynamic>>
          >(
            commonNames,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterCertificateCommonNamesCommonName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'x509StoreName': x509StoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonNames: pulumi.decodeInput(
        map['commonNames'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterCertificateCommonNamesCommonName.fromMap,
        ),
      ),
      x509StoreName: pulumi.decodeInput(
        map['x509StoreName'],
        pulumi.decodeString,
      ),
    );
  }
}
