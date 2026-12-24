// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Cloud Function.
class const CloudFunctionInfoResponseNetworkmanagementV1beta1({
  /// Name of a Cloud Function.
  required final pulumi.Input<String> displayName,

  /// Location in which the Cloud Function is deployed.
  required final pulumi.Input<String> location,

  /// URI of a Cloud Function.
  required final pulumi.Input<String> uri,

  /// Latest successfully deployed version id of the Cloud Function.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'location': location,
      'uri': uri,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
