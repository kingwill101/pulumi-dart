// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_tl_certificate_acm.dart';
import 'get_virtual_node_spec_listener_tl_certificate_file.dart';
import 'get_virtual_node_spec_listener_tl_certificate_sd.dart';

class const GetVirtualNodeSpecListenerTlCertificate({
  /// AWS Certificate Manager (ACM) certificate. See `spec.listener.tls.certificate.acm` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlCertificateAcm>>
  acms,

  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlCertificateFile>>
  files,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate. See `spec.listener.tls.validation.trust.sds` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlCertificateSd>>
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acms':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlCertificateAcm>,
            List<Map<String, dynamic>>
          >(
            acms,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlCertificateAcm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'files':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlCertificateFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlCertificateFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlCertificateSd>,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlCertificateSd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acms: pulumi.decodeInput(
        map['acms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlCertificateAcm.fromMap,
        ),
      ),
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlCertificateFile.fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlCertificateSd.fromMap,
        ),
      ),
    );
  }
}
