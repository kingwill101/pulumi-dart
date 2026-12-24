// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement mdn settings.
class const AS2MdnSettingsResponse({
  /// The disposition notification to header value.
  final pulumi.Input<String?>? dispositionNotificationTo,

  /// The MDN text.
  final pulumi.Input<String?>? mdnText,

  /// The signing or hashing algorithm.
  required final pulumi.Input<String> micHashingAlgorithm,

  /// The value indicating whether to send or request a MDN.
  required final pulumi.Input<bool> needMDN,

  /// The receipt delivery URL.
  final pulumi.Input<String?>? receiptDeliveryUrl,

  /// The value indicating whether to send inbound MDN to message box.
  required final pulumi.Input<bool> sendInboundMDNToMessageBox,

  /// The value indicating whether to send the asynchronous MDN.
  required final pulumi.Input<bool> sendMDNAsynchronously,

  /// The value indicating whether the MDN needs to be signed or not.
  required final pulumi.Input<bool> signMDN,

  /// The value indicating whether to sign the outbound MDN if optional.
  required final pulumi.Input<bool> signOutboundMDNIfOptional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispositionNotificationTo': ?dispositionNotificationTo,
      'mdnText': ?mdnText,
      'micHashingAlgorithm': micHashingAlgorithm,
      'needMDN': needMDN,
      'receiptDeliveryUrl': ?receiptDeliveryUrl,
      'sendInboundMDNToMessageBox': sendInboundMDNToMessageBox,
      'sendMDNAsynchronously': sendMDNAsynchronously,
      'signMDN': signMDN,
      'signOutboundMDNIfOptional': signOutboundMDNIfOptional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dispositionNotificationTo: pulumi.decodeOptionalInput(
        map['dispositionNotificationTo'],
        pulumi.decodeString,
      ),
      mdnText: pulumi.decodeOptionalInput(map['mdnText'], pulumi.decodeString),
      micHashingAlgorithm: pulumi.decodeInput(
        map['micHashingAlgorithm'],
        pulumi.decodeString,
      ),
      needMDN: pulumi.decodeInput(map['needMDN'], pulumi.decodeBool),
      receiptDeliveryUrl: pulumi.decodeOptionalInput(
        map['receiptDeliveryUrl'],
        pulumi.decodeString,
      ),
      sendInboundMDNToMessageBox: pulumi.decodeInput(
        map['sendInboundMDNToMessageBox'],
        pulumi.decodeBool,
      ),
      sendMDNAsynchronously: pulumi.decodeInput(
        map['sendMDNAsynchronously'],
        pulumi.decodeBool,
      ),
      signMDN: pulumi.decodeInput(map['signMDN'], pulumi.decodeBool),
      signOutboundMDNIfOptional: pulumi.decodeInput(
        map['signOutboundMDNIfOptional'],
        pulumi.decodeBool,
      ),
    );
  }
}
