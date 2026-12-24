// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExportExportDataQuery({
  /// Query statement. See the [AWS documentation](https://docs.aws.amazon.com/cur/latest/userguide/dataexports-table-dictionary.html) for a list of available tables.
  required final pulumi.Input<String> queryStatement,

  /// Table configuration. See the [AWS documentation](https://docs.aws.amazon.com/cur/latest/userguide/dataexports-table-dictionary.html) for a list of available tables. If a value is set for `tableConfigurations`, all configuration values must be set. For the Cost and Usage Report, `BILLING_VIEW_ARN` must also be set, in addition to the documented settings.
  final pulumi.Input<Map<String, Map<String, String>>?>? tableConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryStatement': queryStatement,
      'tableConfigurations': ?tableConfigurations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryStatement: pulumi.decodeInput(
        map['queryStatement'],
        pulumi.decodeString,
      ),
      tableConfigurations: pulumi.decodeOptionalInput(
        map['tableConfigurations'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
