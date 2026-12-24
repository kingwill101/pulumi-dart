// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CentralizationRuleForOrganizationRuleSourceSourceLogsConfiguration({
  /// Criteria for selecting data sources. Uses the same filter expression format as `logGroupSelectionCriteria`, but operates on Data Source Name and Data Source Type operands. When both `logGroupSelectionCriteria` and `dataSourceSelectionCriteria` are specified, a log event must match both criteria to be centralized. Must be between 1 and 2000 characters.
  final pulumi.Input<String?>? dataSourceSelectionCriteria,

  /// Strategy for handling encrypted log groups. Valid values: `ALLOW`, `SKIP`.
  required final pulumi.Input<String> encryptedLogGroupStrategy,

  /// Criteria for selecting log groups. Use `*` for all log groups or OAM filter syntax like `LogGroupName LIKE '/aws/lambda%'`. Must be between 1 and 2000 characters.
  final pulumi.Input<String?>? logGroupSelectionCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceSelectionCriteria': ?dataSourceSelectionCriteria,
      'encryptedLogGroupStrategy': encryptedLogGroupStrategy,
      'logGroupSelectionCriteria': ?logGroupSelectionCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceSelectionCriteria: pulumi.decodeOptionalInput(
        map['dataSourceSelectionCriteria'],
        pulumi.decodeString,
      ),
      encryptedLogGroupStrategy: pulumi.decodeInput(
        map['encryptedLogGroupStrategy'],
        pulumi.decodeString,
      ),
      logGroupSelectionCriteria: pulumi.decodeOptionalInput(
        map['logGroupSelectionCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
