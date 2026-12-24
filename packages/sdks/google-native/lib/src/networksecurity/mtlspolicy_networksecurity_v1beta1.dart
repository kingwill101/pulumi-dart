// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mtlspolicy_client_validation_mode_networksecurity_v1beta1.dart';
import 'validation_canetworksecurity_v1beta1.dart';

/// Specification of the MTLSPolicy.
class const MTLSPolicyNetworksecurityV1beta1({
  /// Required if the policy is to be used with Traffic Director. For external HTTPS load balancers it must be empty. Defines the mechanism to obtain the Certificate Authority certificate to validate the client certificate.
  final pulumi.Input<List<ValidationCANetworksecurityV1beta1>?>?
  clientValidationCa,

  /// When the client presents an invalid certificate or no certificate to the load balancer, the `client_validation_mode` specifies how the client connection is handled. Required if the policy is to be used with the external HTTPS load balancing. For Traffic Director it must be empty.
  final pulumi.Input<MTLSPolicyClientValidationModeNetworksecurityV1beta1?>?
  clientValidationMode,

  /// Reference to the TrustConfig from certificatemanager.googleapis.com namespace. If specified, the chain validation will be performed against certificates configured in the given TrustConfig. Allowed only if the policy is to be used with external HTTPS load balancers.
  final pulumi.Input<String?>? clientValidationTrustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientValidationCa':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidationCANetworksecurityV1beta1>,
            List<Map<String, dynamic>>
          >(
            clientValidationCa,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationCANetworksecurityV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientValidationMode':
          ?pulumi.Input.mapOptionalInputValue<
            MTLSPolicyClientValidationModeNetworksecurityV1beta1,
            String
          >(clientValidationMode, (value) => value.wireValue),
      'clientValidationTrustConfig': ?clientValidationTrustConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientValidationCa: pulumi.decodeOptionalInput(
        map['clientValidationCa'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationCANetworksecurityV1beta1.fromMap,
        ),
      ),
      clientValidationMode: pulumi.decodeEnumOptionalInput(
        map['clientValidationMode'],
        MTLSPolicyClientValidationModeNetworksecurityV1beta1.fromValue,
      ),
      clientValidationTrustConfig: pulumi.decodeOptionalInput(
        map['clientValidationTrustConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
