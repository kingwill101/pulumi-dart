// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataPolicyDataMaskingPolicy({
  /// The available masking rules. Learn more here: https://cloud.google.com/bigquery/docs/column-data-masking-intro#masking_options.
  /// Possible values are: `SHA256`, `ALWAYS_NULL`, `DEFAULT_MASKING_VALUE`, `LAST_FOUR_CHARACTERS`, `FIRST_FOUR_CHARACTERS`, `EMAIL_MASK`, `DATE_YEAR_MASK`.
  final pulumi.Input<String?>? predefinedExpression,

  /// The name of the BigQuery routine that contains the custom masking routine, in the format of projects/{projectNumber}/datasets/{dataset_id}/routines/{routine_id}.
  final pulumi.Input<String?>? routine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedExpression': ?predefinedExpression,
      'routine': ?routine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedExpression: pulumi.decodeOptionalInput(
        map['predefinedExpression'],
        pulumi.decodeString,
      ),
      routine: pulumi.decodeOptionalInput(map['routine'], pulumi.decodeString),
    );
  }
}
