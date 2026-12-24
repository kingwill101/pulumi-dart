// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'synchronization_job_provision_on_demand_parameter_subject.dart';

class const SynchronizationJobProvisionOnDemandParameter({
  /// The identifier of the synchronization rule to be applied. This rule ID is defined in the schema for a given synchronization job or template.
  required final pulumi.Input<String> ruleId,

  /// One or more `subject` blocks as documented below.
  required final pulumi.Input<
    List<SynchronizationJobProvisionOnDemandParameterSubject>
  >
  subjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleId': ruleId,
      'subjects':
          pulumi.Input.mapInputValue<
            List<SynchronizationJobProvisionOnDemandParameterSubject>,
            List<Map<String, dynamic>>
          >(
            subjects,
            (value) =>
                pulumi.Input.encodeList<
                  SynchronizationJobProvisionOnDemandParameterSubject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      subjects: pulumi.decodeInput(
        map['subjects'],
        (value) => pulumi.decodeObjectList(
          value,
          SynchronizationJobProvisionOnDemandParameterSubject.fromMap,
        ),
      ),
    );
  }
}
