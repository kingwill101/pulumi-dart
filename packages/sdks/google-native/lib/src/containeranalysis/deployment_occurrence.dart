// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_occurrence_platform.dart';

/// The period during which some deployable was active in a runtime.
class const DeploymentOccurrence({
  /// Address of the runtime element hosting this deployment.
  final pulumi.Input<String?>? address,

  /// Configuration used to create this deployment.
  final pulumi.Input<String?>? config,

  /// Beginning of the lifetime of this deployment.
  required final pulumi.Input<String> deployTime,

  /// Platform hosting this deployment.
  final pulumi.Input<DeploymentOccurrencePlatform?>? platform,

  /// End of the lifetime of this deployment.
  final pulumi.Input<String?>? undeployTime,

  /// Identity of the user that triggered this deployment.
  final pulumi.Input<String?>? userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'config': ?config,
      'deployTime': deployTime,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentOccurrencePlatform,
            String
          >(platform, (value) => value.wireValue),
      'undeployTime': ?undeployTime,
      'userEmail': ?userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      config: pulumi.decodeOptionalInput(map['config'], pulumi.decodeString),
      deployTime: pulumi.decodeInput(map['deployTime'], pulumi.decodeString),
      platform: pulumi.decodeEnumOptionalInput(
        map['platform'],
        DeploymentOccurrencePlatform.fromValue,
      ),
      undeployTime: pulumi.decodeOptionalInput(
        map['undeployTime'],
        pulumi.decodeString,
      ),
      userEmail: pulumi.decodeOptionalInput(
        map['userEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
