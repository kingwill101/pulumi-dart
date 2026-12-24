// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'synchronization_job_provision_on_demand_parameter.dart';

/// {@template pulumi_index_synchronization_job_provision_on_demand_synchronization_job_provision_on_demand_args_doc}
/// The set of arguments for SynchronizationJobProvisionOnDemand.
/// {@endtemplate}
/// {@macro pulumi_index_synchronization_job_provision_on_demand_synchronization_job_provision_on_demand_args_doc}
class const SynchronizationJobProvisionOnDemandArgs({
  /// One or more `parameter` blocks as documented below.
  required final pulumi.Input<
    List<SynchronizationJobProvisionOnDemandParameter>
  >
  parameters,

  /// The ID of the service principal for the synchronization job.
  required final pulumi.Input<String> servicePrincipalId,

  /// The ID of the synchronization job.
  required final pulumi.Input<String> synchronizationJobId,

  /// Map of arbitrary keys and values that, when changed, will trigger a re-invocation. To force a re-invocation without changing these keys/values, use the `terraform taint` command.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<SynchronizationJobProvisionOnDemandParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  SynchronizationJobProvisionOnDemandParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalId': servicePrincipalId,
      'synchronizationJobId': synchronizationJobId,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          SynchronizationJobProvisionOnDemandParameter.fromMap,
        ),
      ),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      synchronizationJobId: pulumi.decodeInput(
        map['synchronizationJobId'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
