// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed Virtual Network Settings
class const ManagedVirtualNetworkSettingsResponse({
  /// Allowed Aad Tenant Ids For Linking
  final pulumi.Input<List<String>?>? allowedAadTenantIdsForLinking,

  /// Linked Access Check On Target Resource
  final pulumi.Input<bool?>? linkedAccessCheckOnTargetResource,

  /// Prevent Data Exfiltration
  final pulumi.Input<bool?>? preventDataExfiltration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAadTenantIdsForLinking': ?allowedAadTenantIdsForLinking,
      'linkedAccessCheckOnTargetResource': ?linkedAccessCheckOnTargetResource,
      'preventDataExfiltration': ?preventDataExfiltration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAadTenantIdsForLinking: pulumi.decodeOptionalInput(
        map['allowedAadTenantIdsForLinking'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedAccessCheckOnTargetResource: pulumi.decodeOptionalInput(
        map['linkedAccessCheckOnTargetResource'],
        pulumi.decodeBool,
      ),
      preventDataExfiltration: pulumi.decodeOptionalInput(
        map['preventDataExfiltration'],
        pulumi.decodeBool,
      ),
    );
  }
}
