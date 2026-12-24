// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configuration for private service connect.
class const GoogleCloudAiplatformV1beta1PrivateServiceConnectConfigResponse({
  /// If true, expose the IndexEndpoint via private service connect.
  required final pulumi.Input<bool> enablePrivateServiceConnect,

  /// A list of Projects from which the forwarding rule will target the service attachment.
  required final pulumi.Input<List<String>> projectAllowlist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateServiceConnect': enablePrivateServiceConnect,
      'projectAllowlist': projectAllowlist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateServiceConnect: pulumi.decodeInput(
        map['enablePrivateServiceConnect'],
        pulumi.decodeBool,
      ),
      projectAllowlist: pulumi.decodeInput(
        map['projectAllowlist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
