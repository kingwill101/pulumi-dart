// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dedicated_ip.dart';
import 'app_spec.dart';

/// Input properties used for looking up and filtering App resources.
class const AppState({
  /// The ID the app's currently active deployment.
  final pulumi.Input<String?>? activeDeploymentId,

  /// The uniform resource identifier for the app.
  final pulumi.Input<String?>? appUrn,

  /// The date and time of when the app was created.
  final pulumi.Input<String?>? createdAt,

  /// The dedicated egress IP addresses associated with the app.
  final pulumi.Input<List<AppDedicatedIp>?>? dedicatedIps,

  /// The default URL to access the app.
  final pulumi.Input<String?>? defaultIngress,

  /// (Optional) Controls how many deployments are requested per API page when listing deployments during create/update waits. Defaults to `20`. Reduce this value (for example `5`) if you experience API timeouts when listing deployments.
  final pulumi.Input<int?>? deploymentPerPage,

  /// The live domain of the app.
  final pulumi.Input<String?>? liveDomain,

  /// The live URL of the app.
  final pulumi.Input<String?>? liveUrl,

  /// The ID of the project that the app is assigned to.
  ///
  /// A spec can contain multiple components.
  ///
  /// A `service` can contain:
  final pulumi.Input<String?>? projectId,

  /// A DigitalOcean App spec describing the app.
  final pulumi.Input<AppSpec?>? spec,

  /// The date and time of when the app was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDeploymentId': ?activeDeploymentId,
      'appUrn': ?appUrn,
      'createdAt': ?createdAt,
      'dedicatedIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppDedicatedIp>,
            List<Map<String, dynamic>>
          >(
            dedicatedIps,
            (value) =>
                pulumi.Input.encodeList<AppDedicatedIp, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultIngress': ?defaultIngress,
      'deploymentPerPage': ?deploymentPerPage,
      'liveDomain': ?liveDomain,
      'liveUrl': ?liveUrl,
      'projectId': ?projectId,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<AppSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDeploymentId: pulumi.decodeOptionalInput(
        map['activeDeploymentId'],
        pulumi.decodeString,
      ),
      appUrn: pulumi.decodeOptionalInput(map['appUrn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dedicatedIps: pulumi.decodeOptionalInput(
        map['dedicatedIps'],
        (value) => pulumi.decodeObjectList(value, AppDedicatedIp.fromMap),
      ),
      defaultIngress: pulumi.decodeOptionalInput(
        map['defaultIngress'],
        pulumi.decodeString,
      ),
      deploymentPerPage: pulumi.decodeOptionalInput(
        map['deploymentPerPage'],
        pulumi.decodeInt,
      ),
      liveDomain: pulumi.decodeOptionalInput(
        map['liveDomain'],
        pulumi.decodeString,
      ),
      liveUrl: pulumi.decodeOptionalInput(map['liveUrl'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(map['spec'], AppSpec.fromMap),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
