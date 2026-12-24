// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_input.dart';
import 'open_lineage_job_output.dart';

/// Input properties used for looking up and filtering OpenLineageJob resources.
class const OpenLineageJobState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the OpenLineage job.
  final pulumi.Input<String?>? description,

  /// Input datasets consumed by this job.
  /// Structure is documented below.
  final pulumi.Input<List<OpenLineageJobInput>?>? inputs,

  /// Name of the OpenLineage job.
  final pulumi.Input<String?>? name,

  /// Namespace of the OpenLineage job.
  final pulumi.Input<String?>? namespace,

  /// Output datasets produced by this job.
  /// Structure is documented below.
  final pulumi.Input<List<OpenLineageJobOutput>?>? outputs,

  /// (Output)
  /// Data Lineage process identifier.
  final pulumi.Input<String?>? process,

  /// (Output)
  /// Latest Data Lineage run identifier.
  final pulumi.Input<String?>? run,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'namespace': ?namespace,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobOutput>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'process': ?process,
      'run': ?run,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, OpenLineageJobInput.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(value, OpenLineageJobOutput.fromMap),
      ),
      process: pulumi.decodeOptionalInput(map['process'], pulumi.decodeString),
      run: pulumi.decodeOptionalInput(map['run'], pulumi.decodeString),
    );
  }
}
