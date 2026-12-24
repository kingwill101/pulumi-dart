// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_platform.dart';

/// The period during which some deployable was active in a runtime.
class const DeploymentType({
  /// Address of the runtime element hosting this deployment.
  final pulumi.Input<String?>? address,

  /// Configuration used to create this deployment.
  final pulumi.Input<String?>? config,

  /// Beginning of the lifetime of this deployment.
  final pulumi.Input<String?>? deployTime,

  /// Platform hosting this deployment.
  final pulumi.Input<DeploymentPlatform?>? platform,

  /// Resource URI for the artifact being deployed taken from the deployable field with the same name.
  final pulumi.Input<List<String>?>? resourceUri,

  /// End of the lifetime of this deployment.
  final pulumi.Input<String?>? undeployTime,

  /// Identity of the user that triggered this deployment.
  final pulumi.Input<String?>? userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'config': ?config,
      'deployTime': ?deployTime,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<DeploymentPlatform, String>(
            platform,
            (value) => value.wireValue,
          ),
      'resourceUri': ?resourceUri,
      'undeployTime': ?undeployTime,
      'userEmail': ?userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      config: pulumi.decodeOptionalInput(map['config'], pulumi.decodeString),
      deployTime: pulumi.decodeOptionalInput(
        map['deployTime'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeEnumOptionalInput(
        map['platform'],
        DeploymentPlatform.fromValue,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
