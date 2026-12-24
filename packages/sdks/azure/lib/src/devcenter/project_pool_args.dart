// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_project_pool_project_pool_args_doc}
/// The set of arguments for ProjectPool.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_pool_project_pool_args_doc}
class const ProjectPoolArgs({
  /// The name of the Dev Center Dev Box Definition.
  required final pulumi.Input<String> devBoxDefinitionName,

  /// The name of the Dev Center Attached Network in parent Project of the Dev Center Project Pool.
  required final pulumi.Input<String> devCenterAttachedNetworkName,

  /// The ID of the associated Dev Center Project. Changing this forces a new resource to be created.
  required final pulumi.Input<String> devCenterProjectId,

  /// Specifies whether owners of Dev Boxes in the Dev Center Project Pool are added as local administrators on the Dev Box.
  required final pulumi.Input<bool> localAdministratorEnabled,

  /// The Azure Region where the Dev Center Project Pool should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A list of the regions of the managed Virtual Network. When specified, the Dev Center Project Pool will use a Microsoft managed network.
  ///
  /// &gt; **Note:** Currently only one region can be specified for `managedVirtualNetworkRegions`.
  final pulumi.Input<String?>? managedVirtualNetworkRegions,

  /// Specifies the name of this Dev Center Project Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies whether Dev Boxes in the Pool will have SSO enabled or disabled. Defaults to `false`.
  final pulumi.Input<bool?>? singleSignOnEnabled,

  /// The specified time in minutes to wait before stopping a Dev Center Dev Box once disconnect is detected. Possible values are between `60` and `480`.
  final pulumi.Input<int?>? stopOnDisconnectGracePeriodMinutes,

  /// A mapping of tags which should be assigned to the Dev Center Project Pool.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devBoxDefinitionName': devBoxDefinitionName,
      'devCenterAttachedNetworkName': devCenterAttachedNetworkName,
      'devCenterProjectId': devCenterProjectId,
      'localAdministratorEnabled': localAdministratorEnabled,
      'location': ?location,
      'managedVirtualNetworkRegions': ?managedVirtualNetworkRegions,
      'name': ?name,
      'singleSignOnEnabled': ?singleSignOnEnabled,
      'stopOnDisconnectGracePeriodMinutes': ?stopOnDisconnectGracePeriodMinutes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devBoxDefinitionName: pulumi.decodeInput(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      devCenterAttachedNetworkName: pulumi.decodeInput(
        map['devCenterAttachedNetworkName'],
        pulumi.decodeString,
      ),
      devCenterProjectId: pulumi.decodeInput(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      localAdministratorEnabled: pulumi.decodeInput(
        map['localAdministratorEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkRegions: pulumi.decodeOptionalInput(
        map['managedVirtualNetworkRegions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      singleSignOnEnabled: pulumi.decodeOptionalInput(
        map['singleSignOnEnabled'],
        pulumi.decodeBool,
      ),
      stopOnDisconnectGracePeriodMinutes: pulumi.decodeOptionalInput(
        map['stopOnDisconnectGracePeriodMinutes'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
