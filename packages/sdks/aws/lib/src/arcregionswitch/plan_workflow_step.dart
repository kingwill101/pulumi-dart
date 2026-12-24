// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_arc_routing_control_config.dart';
import 'plan_workflow_step_aurora_provisioned_scaling_config.dart';
import 'plan_workflow_step_aurora_serverless_scaling_config.dart';
import 'plan_workflow_step_custom_action_lambda_config.dart';
import 'plan_workflow_step_document_db_config.dart';
import 'plan_workflow_step_ec2_asg_capacity_increase_config.dart';
import 'plan_workflow_step_ecs_capacity_increase_config.dart';
import 'plan_workflow_step_eks_resource_scaling_config.dart';
import 'plan_workflow_step_execution_approval_config.dart';
import 'plan_workflow_step_global_aurora_config.dart';
import 'plan_workflow_step_lambda_event_source_mapping_config.dart';
import 'plan_workflow_step_neptune_global_database_config.dart';
import 'plan_workflow_step_parallel_config.dart';
import 'plan_workflow_step_rds_create_cross_region_read_replica_config.dart';
import 'plan_workflow_step_rds_promote_read_replica_config.dart';
import 'plan_workflow_step_rds_switchover_read_replica_config.dart';
import 'plan_workflow_step_region_switch_plan_config.dart';
import 'plan_workflow_step_route53_health_check_config.dart';

class const PlanWorkflowStep({
  /// Configuration for ARC routing control. See `arcRoutingControlConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepArcRoutingControlConfig>?>?
  arcRoutingControlConfigs,

  /// Configuration for Aurora provisioned scaling. See `auroraProvisionedScalingConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepAuroraProvisionedScalingConfig>?>?
  auroraProvisionedScalingConfigs,

  /// Configuration for Aurora Serverless scaling. See `auroraServerlessScalingConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepAuroraServerlessScalingConfig>?>?
  auroraServerlessScalingConfigs,

  /// Configuration for Lambda function execution. See `customActionLambdaConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepCustomActionLambdaConfig>?>?
  customActionLambdaConfigs,

  /// Description of the plan.
  final pulumi.Input<String?>? description,

  /// Configuration for DocumentDB global cluster operations. See `documentDbConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepDocumentDbConfig>?>?
  documentDbConfigs,

  /// Configuration for EC2 Auto Scaling group capacity increase. See `ec2AsgCapacityIncreaseConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEc2AsgCapacityIncreaseConfig>?>?
  ec2AsgCapacityIncreaseConfigs,

  /// Configuration for ECS service capacity increase. See `ecsCapacityIncreaseConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEcsCapacityIncreaseConfig>?>?
  ecsCapacityIncreaseConfigs,

  /// Configuration for EKS resource scaling. See `eksResourceScalingConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEksResourceScalingConfig>?>?
  eksResourceScalingConfigs,

  /// Configuration for manual approval steps. See `executionApprovalConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepExecutionApprovalConfig>?>?
  executionApprovalConfigs,

  /// Type of execution block. Valid values: `ARCRegionSwitchPlan`, `ARCRoutingControl`, `AuroraGlobalDatabase`, `CustomActionLambda`, `DocumentDb`, `EC2AutoScaling`, `ECSServiceScaling`, `EKSResourceScaling`, `ManualApproval`, `Parallel`, `RdsCreateCrossRegionReplica`, `RdsPromoteReadReplica`, `RdsSwitchoverReadReplica`, `Route53HealthCheck`.
  required final pulumi.Input<String> executionBlockType,

  /// Configuration for Aurora Global Database operations. See `globalAuroraConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepGlobalAuroraConfig>?>?
  globalAuroraConfigs,

  /// Configuration for Lambda event source mapping operations. See `lambdaEventSourceMappingConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepLambdaEventSourceMappingConfig>?>?
  lambdaEventSourceMappingConfigs,

  /// Name of the plan. Must be unique within the account.
  required final pulumi.Input<String> name,

  /// Configuration for Neptune global database operations. See `neptuneGlobalDatabaseConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepNeptuneGlobalDatabaseConfig>?>?
  neptuneGlobalDatabaseConfigs,

  /// Configuration for parallel execution of multiple steps. See `parallelConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepParallelConfig>?>? parallelConfigs,

  /// Configuration for creating cross-region RDS read replicas. See `rdsCreateCrossRegionReadReplicaConfig` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepRdsCreateCrossRegionReadReplicaConfig>?
  >?
  rdsCreateCrossRegionReadReplicaConfigs,

  /// Configuration for promoting RDS read replicas. See `rdsPromoteReadReplicaConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepRdsPromoteReadReplicaConfig>?>?
  rdsPromoteReadReplicaConfigs,

  /// Configuration for switching over RDS read replicas. See `rdsSwitchoverReadReplicaConfig` Block for details.
  final pulumi.Input<PlanWorkflowStepRdsSwitchoverReadReplicaConfig?>?
  rdsSwitchoverReadReplicaConfig,

  /// Configuration for executing a nested region switch plan. See `regionSwitchPlanConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepRegionSwitchPlanConfig>?>?
  regionSwitchPlanConfigs,

  /// Configuration for Route53 health check operations. See `route53HealthCheckConfig` Block for details.
  final pulumi.Input<List<PlanWorkflowStepRoute53HealthCheckConfig>?>?
  route53HealthCheckConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcRoutingControlConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepArcRoutingControlConfig>,
            List<Map<String, dynamic>>
          >(
            arcRoutingControlConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepArcRoutingControlConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'auroraProvisionedScalingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepAuroraProvisionedScalingConfig>,
            List<Map<String, dynamic>>
          >(
            auroraProvisionedScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepAuroraProvisionedScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'auroraServerlessScalingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepAuroraServerlessScalingConfig>,
            List<Map<String, dynamic>>
          >(
            auroraServerlessScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepAuroraServerlessScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customActionLambdaConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepCustomActionLambdaConfig>,
            List<Map<String, dynamic>>
          >(
            customActionLambdaConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepCustomActionLambdaConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'documentDbConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepDocumentDbConfig>,
            List<Map<String, dynamic>>
          >(
            documentDbConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepDocumentDbConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ec2AsgCapacityIncreaseConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEc2AsgCapacityIncreaseConfig>,
            List<Map<String, dynamic>>
          >(
            ec2AsgCapacityIncreaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEc2AsgCapacityIncreaseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ecsCapacityIncreaseConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEcsCapacityIncreaseConfig>,
            List<Map<String, dynamic>>
          >(
            ecsCapacityIncreaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEcsCapacityIncreaseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eksResourceScalingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEksResourceScalingConfig>,
            List<Map<String, dynamic>>
          >(
            eksResourceScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEksResourceScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionApprovalConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepExecutionApprovalConfig>,
            List<Map<String, dynamic>>
          >(
            executionApprovalConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepExecutionApprovalConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionBlockType': executionBlockType,
      'globalAuroraConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepGlobalAuroraConfig>,
            List<Map<String, dynamic>>
          >(
            globalAuroraConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepGlobalAuroraConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lambdaEventSourceMappingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepLambdaEventSourceMappingConfig>,
            List<Map<String, dynamic>>
          >(
            lambdaEventSourceMappingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepLambdaEventSourceMappingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'neptuneGlobalDatabaseConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepNeptuneGlobalDatabaseConfig>,
            List<Map<String, dynamic>>
          >(
            neptuneGlobalDatabaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepNeptuneGlobalDatabaseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parallelConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepParallelConfig>,
            List<Map<String, dynamic>>
          >(
            parallelConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rdsCreateCrossRegionReadReplicaConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepRdsCreateCrossRegionReadReplicaConfig>,
            List<Map<String, dynamic>>
          >(
            rdsCreateCrossRegionReadReplicaConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepRdsCreateCrossRegionReadReplicaConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rdsPromoteReadReplicaConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepRdsPromoteReadReplicaConfig>,
            List<Map<String, dynamic>>
          >(
            rdsPromoteReadReplicaConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepRdsPromoteReadReplicaConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rdsSwitchoverReadReplicaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PlanWorkflowStepRdsSwitchoverReadReplicaConfig,
            Map<String, dynamic>
          >(rdsSwitchoverReadReplicaConfig, (value) => value.toMap()),
      'regionSwitchPlanConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepRegionSwitchPlanConfig>,
            List<Map<String, dynamic>>
          >(
            regionSwitchPlanConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepRegionSwitchPlanConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'route53HealthCheckConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepRoute53HealthCheckConfig>,
            List<Map<String, dynamic>>
          >(
            route53HealthCheckConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepRoute53HealthCheckConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcRoutingControlConfigs: pulumi.decodeOptionalInput(
        map['arcRoutingControlConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepArcRoutingControlConfig.fromMap,
        ),
      ),
      auroraProvisionedScalingConfigs: pulumi.decodeOptionalInput(
        map['auroraProvisionedScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepAuroraProvisionedScalingConfig.fromMap,
        ),
      ),
      auroraServerlessScalingConfigs: pulumi.decodeOptionalInput(
        map['auroraServerlessScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepAuroraServerlessScalingConfig.fromMap,
        ),
      ),
      customActionLambdaConfigs: pulumi.decodeOptionalInput(
        map['customActionLambdaConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepCustomActionLambdaConfig.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentDbConfigs: pulumi.decodeOptionalInput(
        map['documentDbConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepDocumentDbConfig.fromMap,
        ),
      ),
      ec2AsgCapacityIncreaseConfigs: pulumi.decodeOptionalInput(
        map['ec2AsgCapacityIncreaseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEc2AsgCapacityIncreaseConfig.fromMap,
        ),
      ),
      ecsCapacityIncreaseConfigs: pulumi.decodeOptionalInput(
        map['ecsCapacityIncreaseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEcsCapacityIncreaseConfig.fromMap,
        ),
      ),
      eksResourceScalingConfigs: pulumi.decodeOptionalInput(
        map['eksResourceScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEksResourceScalingConfig.fromMap,
        ),
      ),
      executionApprovalConfigs: pulumi.decodeOptionalInput(
        map['executionApprovalConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepExecutionApprovalConfig.fromMap,
        ),
      ),
      executionBlockType: pulumi.decodeInput(
        map['executionBlockType'],
        pulumi.decodeString,
      ),
      globalAuroraConfigs: pulumi.decodeOptionalInput(
        map['globalAuroraConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepGlobalAuroraConfig.fromMap,
        ),
      ),
      lambdaEventSourceMappingConfigs: pulumi.decodeOptionalInput(
        map['lambdaEventSourceMappingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepLambdaEventSourceMappingConfig.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      neptuneGlobalDatabaseConfigs: pulumi.decodeOptionalInput(
        map['neptuneGlobalDatabaseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepNeptuneGlobalDatabaseConfig.fromMap,
        ),
      ),
      parallelConfigs: pulumi.decodeOptionalInput(
        map['parallelConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfig.fromMap,
        ),
      ),
      rdsCreateCrossRegionReadReplicaConfigs: pulumi.decodeOptionalInput(
        map['rdsCreateCrossRegionReadReplicaConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepRdsCreateCrossRegionReadReplicaConfig.fromMap,
        ),
      ),
      rdsPromoteReadReplicaConfigs: pulumi.decodeOptionalInput(
        map['rdsPromoteReadReplicaConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepRdsPromoteReadReplicaConfig.fromMap,
        ),
      ),
      rdsSwitchoverReadReplicaConfig: pulumi.decodeOptionalObjectInput(
        map['rdsSwitchoverReadReplicaConfig'],
        PlanWorkflowStepRdsSwitchoverReadReplicaConfig.fromMap,
      ),
      regionSwitchPlanConfigs: pulumi.decodeOptionalInput(
        map['regionSwitchPlanConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepRegionSwitchPlanConfig.fromMap,
        ),
      ),
      route53HealthCheckConfigs: pulumi.decodeOptionalInput(
        map['route53HealthCheckConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepRoute53HealthCheckConfig.fromMap,
        ),
      ),
    );
  }
}
