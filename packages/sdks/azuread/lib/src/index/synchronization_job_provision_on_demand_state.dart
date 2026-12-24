// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'synchronization_job_provision_on_demand_parameter.dart';

/// Input properties used for looking up and filtering SynchronizationJobProvisionOnDemand resources.
class const SynchronizationJobProvisionOnDemandState({
  /// One or more `parameter` blocks as documented below.
  final pulumi.Input<List<SynchronizationJobProvisionOnDemandParameter>?>?
  parameters,

  /// The ID of the service principal for the synchronization job.
  final pulumi.Input<String?>? servicePrincipalId,

  /// The ID of the synchronization job.
  final pulumi.Input<String?>? synchronizationJobId,

  /// Map of arbitrary keys and values that, when changed, will trigger a re-invocation. To force a re-invocation without changing these keys/values, use the `terraform taint` command.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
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
      'servicePrincipalId': ?servicePrincipalId,
      'synchronizationJobId': ?synchronizationJobId,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          SynchronizationJobProvisionOnDemandParameter.fromMap,
        ),
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      synchronizationJobId: pulumi.decodeOptionalInput(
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
