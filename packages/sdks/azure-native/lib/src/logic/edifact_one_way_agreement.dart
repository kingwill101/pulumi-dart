// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_identity.dart';
import 'edifact_protocol_settings.dart';

/// The Edifact one way agreement.
class const EdifactOneWayAgreement({
  /// The EDIFACT protocol settings.
  required final pulumi.Input<EdifactProtocolSettings> protocolSettings,

  /// The receiver business identity
  required final pulumi.Input<BusinessIdentity> receiverBusinessIdentity,

  /// The sender business identity
  required final pulumi.Input<BusinessIdentity> senderBusinessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolSettings':
          pulumi.Input.mapInputValue<
            EdifactProtocolSettings,
            Map<String, dynamic>
          >(protocolSettings, (value) => value.toMap()),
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
        EdifactProtocolSettings.fromMap,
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
