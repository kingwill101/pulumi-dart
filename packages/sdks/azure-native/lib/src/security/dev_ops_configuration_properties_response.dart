// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_response.dart';
import 'dev_ops_capability_response.dart';

/// DevOps Configuration properties.
class const DevOpsConfigurationPropertiesResponse({
  /// Authorization payload.
  final pulumi.Input<AuthorizationResponse?>? authorization,

  /// AutoDiscovery states.
  final pulumi.Input<String?>? autoDiscovery,

  /// List of capabilities assigned to the DevOps configuration during the discovery process.
  required final pulumi.Input<List<DevOpsCapabilityResponse>> capabilities,

  /// The provisioning state of the resource.
  ///
  /// Pending - Provisioning pending.
  /// Failed - Provisioning failed.
  /// Succeeded - Successful provisioning.
  /// Canceled - Provisioning canceled.
  /// PendingDeletion - Deletion pending.
  /// DeletionSuccess - Deletion successful.
  /// DeletionFailure - Deletion failure.
  final pulumi.Input<String?>? provisioningState,

  /// Gets or sets resource status message.
  required final pulumi.Input<String> provisioningStatusMessage,

  /// Gets or sets time when resource was last checked.
  required final pulumi.Input<String> provisioningStatusUpdateTimeUtc,

  /// List of top-level inventory to select when AutoDiscovery is disabled.
  /// This field is ignored when AutoDiscovery is enabled.
  final pulumi.Input<List<String>?>? topLevelInventoryList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationResponse,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'autoDiscovery': ?autoDiscovery,
      'capabilities':
          pulumi.Input.mapInputValue<
            List<DevOpsCapabilityResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  DevOpsCapabilityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
      'provisioningStatusMessage': provisioningStatusMessage,
      'provisioningStatusUpdateTimeUtc': provisioningStatusUpdateTimeUtc,
      'topLevelInventoryList': ?topLevelInventoryList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        AuthorizationResponse.fromMap,
      ),
      autoDiscovery: pulumi.decodeOptionalInput(
        map['autoDiscovery'],
        pulumi.decodeString,
      ),
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) =>
            pulumi.decodeObjectList(value, DevOpsCapabilityResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      provisioningStatusMessage: pulumi.decodeInput(
        map['provisioningStatusMessage'],
        pulumi.decodeString,
      ),
      provisioningStatusUpdateTimeUtc: pulumi.decodeInput(
        map['provisioningStatusUpdateTimeUtc'],
        pulumi.decodeString,
      ),
      topLevelInventoryList: pulumi.decodeOptionalInput(
        map['topLevelInventoryList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
