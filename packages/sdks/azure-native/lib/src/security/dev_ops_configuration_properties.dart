// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization.dart';

/// DevOps Configuration properties.
class const DevOpsConfigurationProperties({
  /// Authorization payload.
  final pulumi.Input<Authorization?>? authorization,

  /// AutoDiscovery states.
  final pulumi.Input<dynamic>? autoDiscovery,

  /// The provisioning state of the resource.
  ///
  /// Pending - Provisioning pending.
  /// Failed - Provisioning failed.
  /// Succeeded - Successful provisioning.
  /// Canceled - Provisioning canceled.
  /// PendingDeletion - Deletion pending.
  /// DeletionSuccess - Deletion successful.
  /// DeletionFailure - Deletion failure.
  final pulumi.Input<dynamic>? provisioningState,

  /// List of top-level inventory to select when AutoDiscovery is disabled.
  /// This field is ignored when AutoDiscovery is enabled.
  final pulumi.Input<List<String>?>? topLevelInventoryList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            Authorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'autoDiscovery': ?autoDiscovery,
      'provisioningState': ?provisioningState,
      'topLevelInventoryList': ?topLevelInventoryList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        Authorization.fromMap,
      ),
      autoDiscovery: pulumi.decodeOptionalInput(
        map['autoDiscovery'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      topLevelInventoryList: pulumi.decodeOptionalInput(
        map['topLevelInventoryList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
