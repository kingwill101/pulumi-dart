// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Cloud Run revision.
class const CloudRunRevisionInfoResponseNetworkmanagementV1beta1({
  /// Name of a Cloud Run revision.
  required final pulumi.Input<String> displayName,

  /// Location in which this revision is deployed.
  required final pulumi.Input<String> location,

  /// ID of Cloud Run Service this revision belongs to.
  required final pulumi.Input<String> serviceName,

  /// URI of Cloud Run service this revision belongs to.
  required final pulumi.Input<String> serviceUri,

  /// URI of a Cloud Run revision.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'location': location,
      'serviceName': serviceName,
      'serviceUri': serviceUri,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
