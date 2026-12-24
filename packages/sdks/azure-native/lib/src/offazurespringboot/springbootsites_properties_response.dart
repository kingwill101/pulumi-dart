// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The springbootsites resource definition.
class const SpringbootsitesPropertiesResponse({
  /// The master site ID from Azure Migrate.
  final pulumi.Input<String?>? masterSiteId,

  /// The migrate project ID from Azure Migrate.
  final pulumi.Input<String?>? migrateProjectId,

  /// The resource provisioning state.
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'masterSiteId': ?masterSiteId,
      'migrateProjectId': ?migrateProjectId,
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      masterSiteId: pulumi.decodeOptionalInput(
        map['masterSiteId'],
        pulumi.decodeString,
      ),
      migrateProjectId: pulumi.decodeOptionalInput(
        map['migrateProjectId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
