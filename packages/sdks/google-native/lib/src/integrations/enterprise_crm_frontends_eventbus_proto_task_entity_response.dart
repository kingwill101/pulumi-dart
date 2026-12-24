// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_task_metadata_response.dart';
import 'enterprise_crm_eventbus_proto_task_ui_config_response.dart';
import 'enterprise_crm_eventbus_stats_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_param_specs_message_response.dart';

/// Contains a task's metadata and associated information. Next available id: 7
class const EnterpriseCrmFrontendsEventbusProtoTaskEntityResponse({
  /// True if the task has conflict with vpcsc
  required final pulumi.Input<bool> disabledForVpcSc,

  /// Metadata inclueds the task name, author and so on.
  required final pulumi.Input<EnterpriseCrmEventbusProtoTaskMetadataResponse>
  metadata,

  /// Declarations for inputs/outputs for a TypedTask. This is also associated with the METADATA mask.
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoParamSpecsMessageResponse
  >
  paramSpecs,

  /// Deprecated - statistics from the Monarch query.
  required final pulumi.Input<EnterpriseCrmEventbusStatsResponse> stats,

  /// Defines the type of the task
  required final pulumi.Input<String> taskType,

  /// UI configuration for this task Also associated with the METADATA mask.
  required final pulumi.Input<EnterpriseCrmEventbusProtoTaskUiConfigResponse>
  uiConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledForVpcSc': disabledForVpcSc,
      'metadata':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoTaskMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'paramSpecs':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoParamSpecsMessageResponse,
            Map<String, dynamic>
          >(paramSpecs, (value) => value.toMap()),
      'stats':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusStatsResponse,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
      'taskType': taskType,
      'uiConfig':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoTaskUiConfigResponse,
            Map<String, dynamic>
          >(uiConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledForVpcSc: pulumi.decodeInput(
        map['disabledForVpcSc'],
        pulumi.decodeBool,
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        EnterpriseCrmEventbusProtoTaskMetadataResponse.fromMap,
      ),
      paramSpecs: pulumi.decodeObjectInput(
        map['paramSpecs'],
        EnterpriseCrmFrontendsEventbusProtoParamSpecsMessageResponse.fromMap,
      ),
      stats: pulumi.decodeObjectInput(
        map['stats'],
        EnterpriseCrmEventbusStatsResponse.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      uiConfig: pulumi.decodeObjectInput(
        map['uiConfig'],
        EnterpriseCrmEventbusProtoTaskUiConfigResponse.fromMap,
      ),
    );
  }
}
