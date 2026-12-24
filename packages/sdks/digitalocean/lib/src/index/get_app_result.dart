// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_dedicated_ip.dart';
import 'get_app_spec.dart';

/// Result data returned by getApp.
class const GetAppResult({
  /// The ID the app's currently active deployment.
  final String? activeDeploymentId,
  final String? appId,

  /// The date and time of when the app was created.
  final String? createdAt,

  /// A list of dedicated egress IP addresses associated with the app.
  final List<GetAppDedicatedIp>? dedicatedIps,

  /// The default URL to access the app.
  final String? defaultIngress,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The live domain of the app.
  final String? liveDomain,

  /// The live URL of the app.
  final String? liveUrl,

  /// The ID of the project that the app is assigned to.
  final String? projectId,

  /// A DigitalOcean App spec describing the app.
  final List<GetAppSpec>? specs,

  /// The date and time of when the app was last updated.
  final String? updatedAt,

  /// The uniform resource identifier for the app.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDeploymentId': ?activeDeploymentId,
      'appId': ?appId,
      'createdAt': ?createdAt,
      'dedicatedIps': ?switch (dedicatedIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppDedicatedIp, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'defaultIngress': ?defaultIngress,
      'id': ?id,
      'liveDomain': ?liveDomain,
      'liveUrl': ?liveUrl,
      'projectId': ?projectId,
      'specs': ?switch (specs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppSpec, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updatedAt': ?updatedAt,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDeploymentId: pulumi.decodeOptional(
        map['activeDeploymentId'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dedicatedIps: pulumi.decodeOptional(
        map['dedicatedIps'],
        (value) => pulumi.decodeObjectList(value, GetAppDedicatedIp.fromMap),
      ),
      defaultIngress: pulumi.decodeOptional(
        map['defaultIngress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      liveDomain: pulumi.decodeOptional(map['liveDomain'], pulumi.decodeString),
      liveUrl: pulumi.decodeOptional(map['liveUrl'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      specs: pulumi.decodeOptional(
        map['specs'],
        (value) => pulumi.decodeObjectList(value, GetAppSpec.fromMap),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
