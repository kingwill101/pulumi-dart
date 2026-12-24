// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_model_development_cluster_orchestrator_spec_slurm_spec_node_set.dart';
import 'ai_model_development_cluster_orchestrator_spec_slurm_spec_partition.dart';

class const AiModelDevelopmentClusterOrchestratorSpecSlurmSpec({
  /// Cluster-scoped Slurm settings, emitted as global 'Key=Value' lines in
  /// slurm.conf.
  ///
  /// Keys are Slurm parameter names exactly as documented by SchedMD
  /// (https://slurm.schedmd.com/slurm.conf.html), matched case-insensitively.
  /// Values are written the way slurm.conf writes them, including composite
  /// forms such as 'bf_window=1440,bf_resolution=600'.
  ///
  /// Example:
  /// { "PriorityType":            "priority/multifactor",
  /// "PriorityWeightAge":       "1000",
  /// "PreemptMode":             "SUSPEND,GANG",
  /// "SchedulerParameters":     "bf_window=1440,bf_resolution=600" }
  ///
  /// Unsupported, reserved, or misspelled parameters, and values that are not
  /// legal for the parameter, are rejected at request time with the offending
  /// parameter named; they are never silently dropped. Settings
  /// that apply to a single partition or node pool belong in
  /// 'SlurmPartition.config' or 'SlurmNodeSet.config' instead -
  /// several parameters (e.g. 'DefMemPerCPU', 'OverTimeLimit', 'PreemptMode')
  /// are valid at more than one scope with different meanings and different
  /// legal values.
  ///
  /// On update this map is replaced wholesale; supply the complete desired set.
  final pulumi.Input<Map<String, String>?>? config,

  /// Id of the partition that Slurm jobs submitted without an explicit
  /// partition run on, for example 'sbatch' without '--partition'. Must match
  /// the 'id' of one of 'partitions'.
  ///
  /// If unset, the service uses the first entry of 'partitions' and this field
  /// stays empty; the cluster always has a default partition whether or not this
  /// field is set. Setting it makes the choice independent of list order, which
  /// matters because 'partitions' is replaced wholesale on update: reordering
  /// the list, or prepending a partition to it, otherwise moves the default and
  /// silently redirects every job submitted without '--partition'.
  final pulumi.Input<String?>? defaultPartitionId,

  /// Custom bash scripts executed after each slurm job on every allocated node.
  final pulumi.Input<List<String>?>? epilogBashScripts,

  /// Full name of the Filestore to be mounted as /home directory on every node.
  required final pulumi.Input<String> homeDirectoryStorage,

  /// The node pool id to be used as slurm login node.
  required final pulumi.Input<String> loginNodePoolId,

  /// Node-scoped Slurm settings, keyed by node pool. At most one entry per node
  /// pool. Node pools without an entry use the settings derived by the cluster's
  /// Slurm controller.
  final pulumi.Input<
    List<AiModelDevelopmentClusterOrchestratorSpecSlurmSpecNodeSet>?
  >?
  nodeSets,

  /// The Slurm partitions spec.
  final pulumi.Input<
    List<AiModelDevelopmentClusterOrchestratorSpecSlurmSpecPartition>?
  >?
  partitions,

  /// Custom bash scripts executed before each slurm job on every allocated node.
  final pulumi.Input<List<String>?>? prologBashScripts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'defaultPartitionId': ?defaultPartitionId,
      'epilogBashScripts': ?epilogBashScripts,
      'homeDirectoryStorage': homeDirectoryStorage,
      'loginNodePoolId': loginNodePoolId,
      'nodeSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterOrchestratorSpecSlurmSpecNodeSet>,
            List<Map<String, dynamic>>
          >(
            nodeSets,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterOrchestratorSpecSlurmSpecNodeSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterOrchestratorSpecSlurmSpecPartition>,
            List<Map<String, dynamic>>
          >(
            partitions,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterOrchestratorSpecSlurmSpecPartition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prologBashScripts': ?prologBashScripts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultPartitionId: pulumi.decodeOptionalInput(
        map['defaultPartitionId'],
        pulumi.decodeString,
      ),
      epilogBashScripts: pulumi.decodeOptionalInput(
        map['epilogBashScripts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      homeDirectoryStorage: pulumi.decodeInput(
        map['homeDirectoryStorage'],
        pulumi.decodeString,
      ),
      loginNodePoolId: pulumi.decodeInput(
        map['loginNodePoolId'],
        pulumi.decodeString,
      ),
      nodeSets: pulumi.decodeOptionalInput(
        map['nodeSets'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterOrchestratorSpecSlurmSpecNodeSet.fromMap,
        ),
      ),
      partitions: pulumi.decodeOptionalInput(
        map['partitions'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterOrchestratorSpecSlurmSpecPartition.fromMap,
        ),
      ),
      prologBashScripts: pulumi.decodeOptionalInput(
        map['prologBashScripts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
