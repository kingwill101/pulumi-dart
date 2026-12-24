// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationPolicyConnectionRulesRdp({
  /// Clipboard formats allowed when copying from local machine to remote RDP session.
  final pulumi.Input<List<String>?>? allowedClipboardLocalToRemoteFormats,

  /// Clipboard formats allowed when copying from remote RDP session to local machine.
  final pulumi.Input<List<String>?>? allowedClipboardRemoteToLocalFormats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClipboardLocalToRemoteFormats':
          ?allowedClipboardLocalToRemoteFormats,
      'allowedClipboardRemoteToLocalFormats':
          ?allowedClipboardRemoteToLocalFormats,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClipboardLocalToRemoteFormats: pulumi.decodeOptionalInput(
        map['allowedClipboardLocalToRemoteFormats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedClipboardRemoteToLocalFormats: pulumi.decodeOptionalInput(
        map['allowedClipboardRemoteToLocalFormats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
