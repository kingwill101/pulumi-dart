// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_asset_status_dataset_response.dart';
import 'namespace_asset_status_event_response.dart';
import 'namespace_asset_status_management_group_response.dart';
import 'namespace_asset_status_stream_response.dart';
import 'status_config_response.dart';

/// Defines the asset status properties.
class const NamespaceAssetStatusResponse({
  /// Defines the asset status config properties.
  required final pulumi.Input<StatusConfigResponse> config,

  /// Array of dataset statuses that describe the status of each dataset.
  required final pulumi.Input<List<NamespaceAssetStatusDatasetResponse>>
  datasets,

  /// Array of event statuses that describe the status of each event.
  required final pulumi.Input<List<NamespaceAssetStatusEventResponse>> events,

  /// Array of management group statuses that describe the status of each management group.
  required final pulumi.Input<List<NamespaceAssetStatusManagementGroupResponse>>
  managementGroups,

  /// Array of stream statuses that describe the status of each stream.
  required final pulumi.Input<List<NamespaceAssetStatusStreamResponse>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            StatusConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'datasets':
          pulumi.Input.mapInputValue<
            List<NamespaceAssetStatusDatasetResponse>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceAssetStatusDatasetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'events':
          pulumi.Input.mapInputValue<
            List<NamespaceAssetStatusEventResponse>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceAssetStatusEventResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managementGroups':
          pulumi.Input.mapInputValue<
            List<NamespaceAssetStatusManagementGroupResponse>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceAssetStatusManagementGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'streams':
          pulumi.Input.mapInputValue<
            List<NamespaceAssetStatusStreamResponse>,
            List<Map<String, dynamic>>
          >(
            streams,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceAssetStatusStreamResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        StatusConfigResponse.fromMap,
      ),
      datasets: pulumi.decodeInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceAssetStatusDatasetResponse.fromMap,
        ),
      ),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceAssetStatusEventResponse.fromMap,
        ),
      ),
      managementGroups: pulumi.decodeInput(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceAssetStatusManagementGroupResponse.fromMap,
        ),
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceAssetStatusStreamResponse.fromMap,
        ),
      ),
    );
  }
}
