// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateConnectionPscInterfaceConfig({
  /// Fully qualified name of the Network Attachment that DMS will connect to.
  /// Format: projects/{project}/regions/{region}/networkAttachments/{name}
  required final pulumi.Input<String> networkAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkAttachment': networkAttachment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAttachment: pulumi.decodeInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
