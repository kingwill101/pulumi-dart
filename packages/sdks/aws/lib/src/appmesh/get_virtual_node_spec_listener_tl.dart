// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_tl_certificate.dart';
import 'get_virtual_node_spec_listener_tl_validation.dart';

class const GetVirtualNodeSpecListenerTl({
  /// Listener's TLS certificate. See `spec.listener.tls.certificate` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlCertificate>>
  certificates,

  /// Listener's TLS mode.
  required final pulumi.Input<String> mode,

  /// Listener's TLS validation context. See `spec.listener.tls.validation` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlValidation>>
  validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': mode,
      'validations':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlValidation>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlCertificate.fromMap,
        ),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      validations: pulumi.decodeInput(
        map['validations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlValidation.fromMap,
        ),
      ),
    );
  }
}
