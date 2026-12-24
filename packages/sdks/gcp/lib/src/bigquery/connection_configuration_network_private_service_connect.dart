// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionConfigurationNetworkPrivateServiceConnect({
  /// The resource name of a network attachment in the format of
  /// `projects/{project}/regions/{region}/networkAttachments/{networkAttachment}`.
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
