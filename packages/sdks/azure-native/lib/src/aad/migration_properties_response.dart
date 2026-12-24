// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_progress_response.dart';

/// Migration Properties
class const MigrationPropertiesResponse({
  /// Migration Progress
  required final pulumi.Input<MigrationProgressResponse> migrationProgress,

  /// Old Subnet Id
  required final pulumi.Input<String> oldSubnetId,

  /// Old Vnet Site Id
  required final pulumi.Input<String> oldVnetSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationProgress':
          pulumi.Input.mapInputValue<
            MigrationProgressResponse,
            Map<String, dynamic>
          >(migrationProgress, (value) => value.toMap()),
      'oldSubnetId': oldSubnetId,
      'oldVnetSiteId': oldVnetSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationProgress: pulumi.decodeObjectInput(
        map['migrationProgress'],
        MigrationProgressResponse.fromMap,
      ),
      oldSubnetId: pulumi.decodeInput(map['oldSubnetId'], pulumi.decodeString),
      oldVnetSiteId: pulumi.decodeInput(
        map['oldVnetSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
