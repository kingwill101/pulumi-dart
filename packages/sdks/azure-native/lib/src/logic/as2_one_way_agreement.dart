// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_protocol_settings.dart';
import 'business_identity.dart';

/// The integration account AS2 one-way agreement.
class const AS2OneWayAgreement({
  /// The AS2 protocol settings.
  required final pulumi.Input<AS2ProtocolSettings> protocolSettings,

  /// The receiver business identity
  required final pulumi.Input<BusinessIdentity> receiverBusinessIdentity,

  /// The sender business identity
  required final pulumi.Input<BusinessIdentity> senderBusinessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolSettings':
          pulumi.Input.mapInputValue<AS2ProtocolSettings, Map<String, dynamic>>(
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
        AS2ProtocolSettings.fromMap,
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
