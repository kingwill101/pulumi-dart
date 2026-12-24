// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An artifact that can be deployed in some runtime.
class const DeployableResponseContaineranalysisV1beta1({
  /// Resource URI for the artifact being deployed.
  required final pulumi.Input<List<String>> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceUri': resourceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(
        map['resourceUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
