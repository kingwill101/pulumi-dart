import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_monitor/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMonitorStack extends pulumi.Stack {
  AppwriteMonitorStack() {
    final config = pulumi.Config('appwrite');

    final api = appwrite.Monitor(
      'api',
      args: appwrite.MonitorArgs(
        type: "http".output(),
        name: "API health".output(),
        url: "https://api.example.com/health".output(),
        headers: {"Authorization": "Bearer ${config.require('healthToken')}"}
            .output(),
        rules: pulumi.Output.all([
          jsonEncode({
            "method": "notBetween",
            "attribute": "statusCode",
            "values": [200, 299],
          }).output(),
          jsonEncode({
            "method": "greaterThan",
            "attribute": "latency",
            "values": [2000],
          }).output(),
        ]).apply((values) => values),
        interval: 60.output(),
        severity: "critical".output(),
        escalationId: config.require('onCallId').output(),
      ),
    );

    final database = appwrite.Monitor(
      'database',
      args: appwrite.MonitorArgs(
        type: "tcp".output(),
        name: "Database port".output(),
        host: "db.example.com".output(),
        port: 5432.output(),
      ),
    );

    final bandwidth = appwrite.Monitor(
      'bandwidth',
      args: appwrite.MonitorArgs(
        type: "usage".output(),
        name: "Bandwidth over 5 GB a day".output(),
        rules: pulumi.Output.all([
          jsonEncode({
            "method": "greaterThan",
            "attribute": "network.outbound",
            "values": [5000000000],
          }).output(),
        ]).apply((values) => values),
        window: 86400.output(),
        notifies: ["owner", "developer"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'apiId': api.monitorId,
      'databaseId': database.monitorId,
      'bandwidthId': bandwidth.monitorId,
    });
  }
}
