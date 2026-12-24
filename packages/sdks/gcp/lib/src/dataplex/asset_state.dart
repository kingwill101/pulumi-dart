// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_discovery_spec.dart';
import 'asset_discovery_status.dart';
import 'asset_resource_spec.dart';
import 'asset_resource_status.dart';
import 'asset_security_status.dart';

/// Input properties used for looking up and filtering Asset resources.
class const AssetState({
  /// Output only. The time when the asset was created.
  final pulumi.Input<String?>? createTime,

  /// The zone for the resource
  final pulumi.Input<String?>? dataplexZone,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Description of the asset.
  final pulumi.Input<String?>? description,

  /// Required. Specification of the discovery feature applied to data referenced by this asset. When this spec is left unset, the asset will use the spec set on the parent zone.
  final pulumi.Input<AssetDiscoverySpec?>? discoverySpec,

  /// Output only. Status of the discovery feature applied to data referenced by this asset.
  final pulumi.Input<List<AssetDiscoveryStatus>?>? discoveryStatuses,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. User defined labels for the asset.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The lake for the resource
  final pulumi.Input<String?>? lake,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// The name of the asset.
  final pulumi.Input<String?>? name,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Required. Immutable. Specification of the resource that is referenced by this asset.
  final pulumi.Input<AssetResourceSpec?>? resourceSpec,

  /// Output only. Status of the resource referenced by this asset.
  final pulumi.Input<List<AssetResourceStatus>?>? resourceStatuses,

  /// Output only. Status of the security policy applied to resource referenced by this asset.
  final pulumi.Input<List<AssetSecurityStatus>?>? securityStatuses,

  /// Output only. Current state of the asset. Possible values: STATE_UNSPECIFIED, ACTIVE, CREATING, DELETING, ACTION_REQUIRED
  final pulumi.Input<String?>? state,

  /// Output only. System generated globally unique ID for the asset. This ID will be different if the asset is deleted and re-created with the same name.
  final pulumi.Input<String?>? uid,

  /// Output only. The time when the asset was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataplexZone': ?dataplexZone,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'discoverySpec':
          ?pulumi.Input.mapOptionalInputValue<
            AssetDiscoverySpec,
            Map<String, dynamic>
          >(discoverySpec, (value) => value.toMap()),
      'discoveryStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetDiscoveryStatus>,
            List<Map<String, dynamic>>
          >(
            discoveryStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AssetDiscoveryStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'lake': ?lake,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AssetResourceSpec,
            Map<String, dynamic>
          >(resourceSpec, (value) => value.toMap()),
      'resourceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetResourceStatus>,
            List<Map<String, dynamic>>
          >(
            resourceStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AssetResourceStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetSecurityStatus>,
            List<Map<String, dynamic>>
          >(
            securityStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AssetSecurityStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataplexZone: pulumi.decodeOptionalInput(
        map['dataplexZone'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoverySpec: pulumi.decodeOptionalObjectInput(
        map['discoverySpec'],
        AssetDiscoverySpec.fromMap,
      ),
      discoveryStatuses: pulumi.decodeOptionalInput(
        map['discoveryStatuses'],
        (value) => pulumi.decodeObjectList(value, AssetDiscoveryStatus.fromMap),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lake: pulumi.decodeOptionalInput(map['lake'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceSpec: pulumi.decodeOptionalObjectInput(
        map['resourceSpec'],
        AssetResourceSpec.fromMap,
      ),
      resourceStatuses: pulumi.decodeOptionalInput(
        map['resourceStatuses'],
        (value) => pulumi.decodeObjectList(value, AssetResourceStatus.fromMap),
      ),
      securityStatuses: pulumi.decodeOptionalInput(
        map['securityStatuses'],
        (value) => pulumi.decodeObjectList(value, AssetSecurityStatus.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
