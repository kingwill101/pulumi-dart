// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_identity.dart';
import 'x12_protocol_settings.dart';

/// The X12 one-way agreement.
class const X12OneWayAgreement({
  /// The X12 protocol settings.
  required final pulumi.Input<X12ProtocolSettings> protocolSettings,

  /// The receiver business identity
  required final pulumi.Input<BusinessIdentity> receiverBusinessIdentity,

  /// The sender business identity
  required final pulumi.Input<BusinessIdentity> senderBusinessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolSettings':
          pulumi.Input.mapInputValue<X12ProtocolSettings, Map<String, dynamic>>(
            protocolSettings,
            (value) => value.toMap(),
          ),
      'receiverBusinessIdentity':
          pulumi.Input.mapInputValue<BusinessIdentity, Map<String, dynamic>>(
            receiverBusinessIdentity,
            (value) => value.toMap(),
          ),
      'senderBusinessIdentity':
          pulumi.Input.mapInputValue<BusinessIdentity, Map<String, dynamic>>(
            senderBusinessIdentity,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocolSettings: pulumi.decodeObjectInput(
        map['protocolSettings'],
        X12ProtocolSettings.fromMap,
      ),
      receiverBusinessIdentity: pulumi.decodeObjectInput(
        map['receiverBusinessIdentity'],
        BusinessIdentity.fromMap,
      ),
      senderBusinessIdentity: pulumi.decodeObjectInput(
        map['senderBusinessIdentity'],
        BusinessIdentity.fromMap,
      ),
    );
  }
}
