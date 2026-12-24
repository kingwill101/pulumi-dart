// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';

/// Scope of a Managed Network
class const ScopeResponse({
  /// The collection of management groups covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? managementGroups,

  /// The collection of  subnets covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? subnets,

  /// The collection of subscriptions covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? subscriptions,

  /// The collection of virtual nets covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            subscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      virtualNetworks: pulumi.decodeOptionalInput(
        map['virtualNetworks'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
    );
  }
}
