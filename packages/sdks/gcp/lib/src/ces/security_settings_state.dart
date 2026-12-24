// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_settings_endpoint_control_policy.dart';

/// Input properties used for looking up and filtering SecuritySettings resources.
class const SecuritySettingsState({
  /// Output only. Timestamp when the security settings were created.
  final pulumi.Input<String?>? createTime,

  /// Optional. Endpoint control related settings.
  /// Structure is documented below.
  final pulumi.Input<SecuritySettingsEndpointControlPolicy?>?
  endpointControlPolicy,

  /// Output only. Etag of the resource.
  final pulumi.Input<String?>? etag,

  /// The location of the security settings.
  final pulumi.Input<String?>? location,

  /// Identifier. The unique identifier of the security settings.
  /// Format: projects/{project}/locations/{location}/securitySettings
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. Timestamp when the security settings were last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'endpointControlPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettingsEndpointControlPolicy,
            Map<String, dynamic>
          >(endpointControlPolicy, (value) => value.toMap()),
      'etag': ?etag,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      endpointControlPolicy: pulumi.decodeOptionalObjectInput(
        map['endpointControlPolicy'],
        SecuritySettingsEndpointControlPolicy.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
