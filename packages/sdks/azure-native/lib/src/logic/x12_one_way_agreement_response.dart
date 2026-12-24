// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_identity_response.dart';
import 'x12_protocol_settings_response.dart';

/// The X12 one-way agreement.
class const X12OneWayAgreementResponse({
  /// The X12 protocol settings.
  required final pulumi.Input<X12ProtocolSettingsResponse> protocolSettings,

  /// The receiver business identity
  required final pulumi.Input<BusinessIdentityResponse>
  receiverBusinessIdentity,

  /// The sender business identity
  required final pulumi.Input<BusinessIdentityResponse> senderBusinessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolSettings':
          pulumi.Input.mapInputValue<
            X12ProtocolSettingsResponse,
            Map<String, dynamic>
          >(protocolSettings, (value) => value.toMap()),
      'receiverBusinessIdentity':
          pulumi.Input.mapInputValue<
            BusinessIdentityResponse,
            Map<String, dynamic>
          >(receiverBusinessIdentity, (value) => value.toMap()),
      'senderBusinessIdentity':
          pulumi.Input.mapInputValue<
            BusinessIdentityResponse,
            Map<String, dynamic>
          >(senderBusinessIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocolSettings: pulumi.decodeObjectInput(
        map['protocolSettings'],
        X12ProtocolSettingsResponse.fromMap,
      ),
      receiverBusinessIdentity: pulumi.decodeObjectInput(
        map['receiverBusinessIdentity'],
        BusinessIdentityResponse.fromMap,
      ),
      senderBusinessIdentity: pulumi.decodeObjectInput(
        map['senderBusinessIdentity'],
        BusinessIdentityResponse.fromMap,
      ),
    );
  }
}
