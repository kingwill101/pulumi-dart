// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information for manual implementation for an Azure SQL Database, Server or Elastic Pool Recommended Action.
class const RecommendedActionImplementationInfoResponse({
  /// Gets the method in which this recommended action can be manually implemented. e.g., TSql, AzurePowerShell.
  required final pulumi.Input<String> method,

  /// Gets the manual implementation script. e.g., T-SQL script that could be executed on the database.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': method, 'script': script};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
