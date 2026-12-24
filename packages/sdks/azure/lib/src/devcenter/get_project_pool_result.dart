// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProjectPool.
class const GetProjectPoolResult({
  /// The name of the Dev Center Dev Box Definition.
  final String? devBoxDefinitionName,

  /// The name of the Dev Center Attached Network in parent Project of the Dev Center Project Pool.
  final String? devCenterAttachedNetworkName,
  final String? devCenterProjectId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies whether owners of Dev Boxes in the Dev Center Project Pool are added as local administrators on the Dev Box.
  final bool? localAdministratorEnabled,

  /// The Azure Region where the Dev Center Project Pool exists.
  final String? location,
  final String? name,

  /// Specifies whether Dev Boxes in the Pool will have SSO enabled or disabled.
  final bool? singleSignOnEnabled,

  /// The specified time in minutes to wait before stopping a Dev Center Dev Box once disconnect is detected.
  final int? stopOnDisconnectGracePeriodMinutes,

  /// A mapping of tags assigned to the Dev Center Project Pool.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devBoxDefinitionName': ?devBoxDefinitionName,
      'devCenterAttachedNetworkName': ?devCenterAttachedNetworkName,
      'devCenterProjectId': ?devCenterProjectId,
      'id': ?id,
      'localAdministratorEnabled': ?localAdministratorEnabled,
      'location': ?location,
      'name': ?name,
      'singleSignOnEnabled': ?singleSignOnEnabled,
      'stopOnDisconnectGracePeriodMinutes': ?stopOnDisconnectGracePeriodMinutes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devBoxDefinitionName: pulumi.decodeOptional(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      devCenterAttachedNetworkName: pulumi.decodeOptional(
        map['devCenterAttachedNetworkName'],
        pulumi.decodeString,
      ),
      devCenterProjectId: pulumi.decodeOptional(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAdministratorEnabled: pulumi.decodeOptional(
        map['localAdministratorEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      singleSignOnEnabled: pulumi.decodeOptional(
        map['singleSignOnEnabled'],
        pulumi.decodeBool,
      ),
      stopOnDisconnectGracePeriodMinutes: pulumi.decodeOptional(
        map['stopOnDisconnectGracePeriodMinutes'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
