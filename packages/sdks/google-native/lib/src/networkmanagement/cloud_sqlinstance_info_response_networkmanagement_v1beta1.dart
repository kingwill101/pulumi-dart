// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Cloud SQL instance.
class const CloudSQLInstanceInfoResponseNetworkmanagementV1beta1({
  /// Name of a Cloud SQL instance.
  required final pulumi.Input<String> displayName,

  /// External IP address of a Cloud SQL instance.
  required final pulumi.Input<String> externalIp,

  /// Internal IP address of a Cloud SQL instance.
  required final pulumi.Input<String> internalIp,

  /// URI of a Cloud SQL instance network or empty string if the instance does not have one.
  required final pulumi.Input<String> networkUri,

  /// Region in which the Cloud SQL instance is running.
  required final pulumi.Input<String> region,

  /// URI of a Cloud SQL instance.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'externalIp': externalIp,
      'internalIp': internalIp,
      'networkUri': networkUri,
      'region': region,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externalIp: pulumi.decodeInput(map['externalIp'], pulumi.decodeString),
      internalIp: pulumi.decodeInput(map['internalIp'], pulumi.decodeString),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
