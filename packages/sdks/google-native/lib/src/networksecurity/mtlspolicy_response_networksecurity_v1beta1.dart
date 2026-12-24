// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_caresponse_networksecurity_v1beta1.dart';

/// Specification of the MTLSPolicy.
class const MTLSPolicyResponseNetworksecurityV1beta1({
  /// Required if the policy is to be used with Traffic Director. For external HTTPS load balancers it must be empty. Defines the mechanism to obtain the Certificate Authority certificate to validate the client certificate.
  required final pulumi.Input<List<ValidationCAResponseNetworksecurityV1beta1>>
  clientValidationCa,

  /// When the client presents an invalid certificate or no certificate to the load balancer, the `client_validation_mode` specifies how the client connection is handled. Required if the policy is to be used with the external HTTPS load balancing. For Traffic Director it must be empty.
  required final pulumi.Input<String> clientValidationMode,

  /// Reference to the TrustConfig from certificatemanager.googleapis.com namespace. If specified, the chain validation will be performed against certificates configured in the given TrustConfig. Allowed only if the policy is to be used with external HTTPS load balancers.
  required final pulumi.Input<String> clientValidationTrustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientValidationCa':
          pulumi.Input.mapInputValue<
            List<ValidationCAResponseNetworksecurityV1beta1>,
            List<Map<String, dynamic>>
          >(
            clientValidationCa,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationCAResponseNetworksecurityV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientValidationMode': clientValidationMode,
      'clientValidationTrustConfig': clientValidationTrustConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientValidationCa: pulumi.decodeInput(
        map['clientValidationCa'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationCAResponseNetworksecurityV1beta1.fromMap,
        ),
      ),
      clientValidationMode: pulumi.decodeInput(
        map['clientValidationMode'],
        pulumi.decodeString,
      ),
      clientValidationTrustConfig: pulumi.decodeInput(
        map['clientValidationTrustConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
