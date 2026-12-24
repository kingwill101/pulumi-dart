// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Static input data definition.
class const StaticInputDataResponse({
  /// Mapping of column names to special uses.
  final pulumi.Input<Map<String, String>?>? columns,

  /// The context metadata of the data source.
  final pulumi.Input<String?>? dataContext,

  /// Monitoring input data type enum.
  /// Expected value is 'Static'.
  required final pulumi.Input<String> inputDataType,

  /// [Required] Specifies the type of job.
  required final pulumi.Input<String> jobInputType,

  /// Reference to the component asset used to preprocess the data.
  final pulumi.Input<String?>? preprocessingComponentId,

  /// [Required] Input Asset URI.
  required final pulumi.Input<String> uri,

  /// [Required] The end date of the data window.
  required final pulumi.Input<String> windowEnd,

  /// [Required] The start date of the data window.
  required final pulumi.Input<String> windowStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'dataContext': ?dataContext,
      'inputDataType': inputDataType,
      'jobInputType': jobInputType,
      'preprocessingComponentId': ?preprocessingComponentId,
      'uri': uri,
      'windowEnd': windowEnd,
      'windowStart': windowStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      dataContext: pulumi.decodeOptionalInput(
        map['dataContext'],
        pulumi.decodeString,
      ),
      inputDataType: pulumi.decodeInput(
        map['inputDataType'],
        pulumi.decodeString,
      ),
      jobInputType: pulumi.decodeInput(
        map['jobInputType'],
        pulumi.decodeString,
      ),
      preprocessingComponentId: pulumi.decodeOptionalInput(
        map['preprocessingComponentId'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      windowEnd: pulumi.decodeInput(map['windowEnd'], pulumi.decodeString),
      windowStart: pulumi.decodeInput(map['windowStart'], pulumi.decodeString),
    );
  }
}
