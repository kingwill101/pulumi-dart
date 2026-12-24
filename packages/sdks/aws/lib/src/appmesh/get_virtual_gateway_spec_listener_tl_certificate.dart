// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_tl_certificate_acm.dart';
import 'get_virtual_gateway_spec_listener_tl_certificate_file.dart';
import 'get_virtual_gateway_spec_listener_tl_certificate_sd.dart';

class const GetVirtualGatewaySpecListenerTlCertificate({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlCertificateAcm>
  >
  acms,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlCertificateFile>
  >
  files,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlCertificateSd>
  >
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acms':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlCertificateAcm>,
            List<Map<String, dynamic>>
          >(
            acms,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlCertificateAcm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'files':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlCertificateFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlCertificateFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlCertificateSd>,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlCertificateSd,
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
          GetVirtualGatewaySpecListenerTlCertificateAcm.fromMap,
        ),
      ),
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlCertificateFile.fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlCertificateSd.fromMap,
        ),
      ),
    );
  }
}
