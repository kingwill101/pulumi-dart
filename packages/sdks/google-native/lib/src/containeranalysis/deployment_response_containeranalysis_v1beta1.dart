// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The period during which some deployable was active in a runtime.
class const DeploymentResponseContaineranalysisV1beta1({
  /// Address of the runtime element hosting this deployment.
  required final pulumi.Input<String> address,

  /// Configuration used to create this deployment.
  required final pulumi.Input<String> config,

  /// Beginning of the lifetime of this deployment.
  required final pulumi.Input<String> deployTime,

  /// Platform hosting this deployment.
  required final pulumi.Input<String> platform,

  /// Resource URI for the artifact being deployed taken from the deployable field with the same name.
  required final pulumi.Input<List<String>> resourceUri,

  /// End of the lifetime of this deployment.
  required final pulumi.Input<String> undeployTime,

  /// Identity of the user that triggered this deployment.
  required final pulumi.Input<String> userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'config': config,
      'deployTime': deployTime,
      'platform': platform,
      'resourceUri': resourceUri,
      'undeployTime': undeployTime,
      'userEmail': userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      config: pulumi.decodeInput(map['config'], pulumi.decodeString),
      deployTime: pulumi.decodeInput(map['deployTime'], pulumi.decodeString),
      platform: pulumi.decodeInput(map['platform'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(
        map['resourceUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      undeployTime: pulumi.decodeInput(
        map['undeployTime'],
        pulumi.decodeString,
      ),
      userEmail: pulumi.decodeInput(map['userEmail'], pulumi.decodeString),
    );
  }
}
