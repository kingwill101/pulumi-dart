// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Workspace features.
class const WorkspaceFeaturesResponse({
  /// Dedicated LA cluster resourceId that is linked to the workspaces.
  final pulumi.Input<String?>? clusterResourceId,

  /// Disable Non-AAD based Auth.
  final pulumi.Input<bool?>? disableLocalAuth,

  /// Flag that indicate if data should be exported.
  final pulumi.Input<bool?>? enableDataExport,

  /// Flag that indicate which permission to use - resource or workspace or both.
  final pulumi.Input<bool?>? enableLogAccessUsingOnlyResourcePermissions,

  /// Flag that describes if we want to remove the data after 30 days.
  final pulumi.Input<bool?>? immediatePurgeDataOn30Days,

  /// An indication if the specify workspace is limited to sentinel's unified billing model only.
  required final pulumi.Input<bool> unifiedSentinelBillingOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterResourceId': ?clusterResourceId,
      'disableLocalAuth': ?disableLocalAuth,
      'enableDataExport': ?enableDataExport,
      'enableLogAccessUsingOnlyResourcePermissions':
          ?enableLogAccessUsingOnlyResourcePermissions,
      'immediatePurgeDataOn30Days': ?immediatePurgeDataOn30Days,
      'unifiedSentinelBillingOnly': unifiedSentinelBillingOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterResourceId: pulumi.decodeOptionalInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      enableDataExport: pulumi.decodeOptionalInput(
        map['enableDataExport'],
        pulumi.decodeBool,
      ),
      enableLogAccessUsingOnlyResourcePermissions: pulumi.decodeOptionalInput(
        map['enableLogAccessUsingOnlyResourcePermissions'],
        pulumi.decodeBool,
      ),
      immediatePurgeDataOn30Days: pulumi.decodeOptionalInput(
        map['immediatePurgeDataOn30Days'],
        pulumi.decodeBool,
      ),
      unifiedSentinelBillingOnly: pulumi.decodeInput(
        map['unifiedSentinelBillingOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
