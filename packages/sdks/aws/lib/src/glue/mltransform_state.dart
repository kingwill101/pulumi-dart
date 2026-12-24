// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltransform_input_record_table.dart';
import 'mltransform_parameters.dart';
import 'mltransform_schema.dart';

/// Input properties used for looking up and filtering MLTransform resources.
class const MLTransformState({
  /// ARN of Glue ML Transform.
  final pulumi.Input<String?>? arn,

  /// Description of the ML Transform.
  final pulumi.Input<String?>? description,

  /// Version of glue to use, for example "1.0". For information about available versions, see the [AWS Glue Release Notes](https://docs.aws.amazon.com/glue/latest/dg/release-notes.html).
  final pulumi.Input<String?>? glueVersion,

  /// List of AWS Glue table definitions used by the transform. See `inputRecordTables`.
  final pulumi.Input<List<MLTransformInputRecordTable>?>? inputRecordTables,

  /// Number of labels available for this transform.
  final pulumi.Input<int?>? labelCount,

  /// Number of AWS Glue data processing units (DPUs) that are allocated to task runs for this transform. You can allocate from `2` to `100` DPUs; the default is `10`. `maxCapacity` is a mutually exclusive option with `numberOfWorkers` and `workerType`.
  final pulumi.Input<double?>? maxCapacity,

  /// Maximum number of times to retry this ML Transform if it fails.
  final pulumi.Input<int?>? maxRetries,

  /// Name you assign to this ML Transform. It must be unique in your account.
  final pulumi.Input<String?>? name,

  /// Number of workers of a defined `workerType` that are allocated when an ML Transform runs. Required with `workerType`.
  final pulumi.Input<int?>? numberOfWorkers,

  /// Algorithmic parameters that are specific to the transform type used. Conditionally dependent on the transform type. See `parameters`.
  final pulumi.Input<MLTransformParameters?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role associated with this ML Transform.
  final pulumi.Input<String?>? roleArn,

  /// Object that represents the schema that this transform accepts. See `schema`.
  final pulumi.Input<List<MLTransformSchema>?>? schemas,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ML Transform timeout in minutes. The default is 2880 minutes (48 hours).
  final pulumi.Input<int?>? timeout,

  /// Type of predefined worker that is allocated when an ML Transform runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`. Required with `numberOfWorkers`.
  final pulumi.Input<String?>? workerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'glueVersion': ?glueVersion,
      'inputRecordTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<MLTransformInputRecordTable>,
            List<Map<String, dynamic>>
          >(
            inputRecordTables,
            (value) =>
                pulumi.Input.encodeList<
                  MLTransformInputRecordTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labelCount': ?labelCount,
      'maxCapacity': ?maxCapacity,
      'maxRetries': ?maxRetries,
      'name': ?name,
      'numberOfWorkers': ?numberOfWorkers,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            MLTransformParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'schemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<MLTransformSchema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  MLTransformSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeout': ?timeout,
      'workerType': ?workerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      glueVersion: pulumi.decodeOptionalInput(
        map['glueVersion'],
        pulumi.decodeString,
      ),
      inputRecordTables: pulumi.decodeOptionalInput(
        map['inputRecordTables'],
        (value) =>
            pulumi.decodeObjectList(value, MLTransformInputRecordTable.fromMap),
      ),
      labelCount: pulumi.decodeOptionalInput(
        map['labelCount'],
        pulumi.decodeInt,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeNumber,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        MLTransformParameters.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      schemas: pulumi.decodeOptionalInput(
        map['schemas'],
        (value) => pulumi.decodeObjectList(value, MLTransformSchema.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      workerType: pulumi.decodeOptionalInput(
        map['workerType'],
        pulumi.decodeString,
      ),
    );
  }
}
