// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_value_item_response.dart';
import 'system_data_response.dart';

/// Impacted resource for an event.
class const EventImpactedResourceResponse({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// Additional information.
  final pulumi.Input<List<KeyValueItemResponse>?>? info,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Impacted resource region name.
  required final pulumi.Input<String> targetRegion,

  /// Identity for resource within Microsoft cloud.
  required final pulumi.Input<String> targetResourceId,

  /// Resource type within Microsoft cloud.
  required final pulumi.Input<String> targetResourceType,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'info':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyValueItemResponse>,
            List<Map<String, dynamic>>
          >(
            info,
            (value) =>
                pulumi.Input.encodeList<
                  KeyValueItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'targetRegion': targetRegion,
      'targetResourceId': targetResourceId,
      'targetResourceType': targetResourceType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      info: pulumi.decodeOptionalInput(
        map['info'],
        (value) => pulumi.decodeObjectList(value, KeyValueItemResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetRegion: pulumi.decodeInput(
        map['targetRegion'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      targetResourceType: pulumi.decodeInput(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
