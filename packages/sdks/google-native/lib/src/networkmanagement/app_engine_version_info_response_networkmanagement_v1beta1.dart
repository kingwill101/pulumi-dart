// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with an App Engine version.
class const AppEngineVersionInfoResponseNetworkmanagementV1beta1({
  /// Name of an App Engine version.
  required final pulumi.Input<String> displayName,

  /// App Engine execution environment for a version.
  required final pulumi.Input<String> environment,

  /// Runtime of the App Engine version.
  required final pulumi.Input<String> runtime,

  /// URI of an App Engine version.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'environment': environment,
      'runtime': runtime,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
