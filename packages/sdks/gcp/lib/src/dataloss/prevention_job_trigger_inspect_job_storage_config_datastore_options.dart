// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_datastore_options_kind.dart';
import 'prevention_job_trigger_inspect_job_storage_config_datastore_options_partition_id.dart';

class const PreventionJobTriggerInspectJobStorageConfigDatastoreOptions({
  /// A representation of a Datastore kind.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsKind
  >
  kind,

  /// Datastore partition ID. A partition ID identifies a grouping of entities. The grouping
  /// is always by project and namespace, however the namespace ID may be empty.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsPartitionId
  >
  partitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsKind,
            Map<String, dynamic>
          >(kind, (value) => value.toMap()),
      'partitionId':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsPartitionId,
            Map<String, dynamic>
          >(partitionId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeObjectInput(
        map['kind'],
        PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsKind.fromMap,
      ),
      partitionId: pulumi.decodeObjectInput(
        map['partitionId'],
        PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsPartitionId
            .fromMap,
      ),
    );
  }
}
