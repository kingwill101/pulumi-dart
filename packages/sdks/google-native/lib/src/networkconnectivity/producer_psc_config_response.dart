// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The PSC configurations on producer side.
class const ProducerPscConfigResponse({
  /// The resource path of a service attachment. Example: projects/{projectNumOrId}/regions/{region}/serviceAttachments/{resourceId}.
  required final pulumi.Input<String> serviceAttachmentUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAttachmentUri': serviceAttachmentUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAttachmentUri: pulumi.decodeInput(
        map['serviceAttachmentUri'],
        pulumi.decodeString,
      ),
    );
  }
}
