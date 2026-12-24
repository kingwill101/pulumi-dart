// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fixed input data definition.
class const FixedInputDataResponse({
  /// Mapping of column names to special uses.
  final pulumi.Input<Map<String, String>?>? columns,

  /// The context metadata of the data source.
  final pulumi.Input<String?>? dataContext,

  /// Monitoring input data type enum.
  /// Expected value is 'Fixed'.
  required final pulumi.Input<String> inputDataType,

  /// [Required] Specifies the type of job.
  required final pulumi.Input<String> jobInputType,

  /// [Required] Input Asset URI.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'dataContext': ?dataContext,
      'inputDataType': inputDataType,
      'jobInputType': jobInputType,
      'uri': uri,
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
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
