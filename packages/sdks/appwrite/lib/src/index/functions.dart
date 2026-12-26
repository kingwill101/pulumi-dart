import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_analytics_property_args.dart';
import 'get_analytics_property_result.dart';
import 'get_auth_team_args.dart';
import 'get_auth_team_result.dart';
import 'get_auth_user_args.dart';
import 'get_auth_user_result.dart';
import 'get_documentsdb_args.dart';
import 'get_documentsdb_result.dart';
import 'get_documentsdb_specifications_args.dart';
import 'get_documentsdb_specifications_result.dart';
import 'get_domain_args.dart';
import 'get_domain_result.dart';
import 'get_escalation_args.dart';
import 'get_escalation_result.dart';
import 'get_function_args.dart';
import 'get_function_result.dart';
import 'get_messaging_topic_args.dart';
import 'get_messaging_topic_result.dart';
import 'get_mongo_backups_args.dart';
import 'get_mongo_backups_result.dart';
import 'get_mongo_database_args.dart';
import 'get_mongo_database_result.dart';
import 'get_mongo_database_status_args.dart';
import 'get_mongo_database_status_result.dart';
import 'get_mongo_databases_args.dart';
import 'get_mongo_databases_result.dart';
import 'get_mongo_specifications_args.dart';
import 'get_mongo_specifications_result.dart';
import 'get_monitor_args.dart';
import 'get_monitor_result.dart';
import 'get_mysql_backups_args.dart';
import 'get_mysql_backups_result.dart';
import 'get_mysql_database_args.dart';
import 'get_mysql_database_result.dart';
import 'get_mysql_database_status_args.dart';
import 'get_mysql_database_status_result.dart';
import 'get_mysql_databases_args.dart';
import 'get_mysql_databases_result.dart';
import 'get_mysql_specifications_args.dart';
import 'get_mysql_specifications_result.dart';
import 'get_postgresql_backups_args.dart';
import 'get_postgresql_backups_result.dart';
import 'get_postgresql_database_args.dart';
import 'get_postgresql_database_result.dart';
import 'get_postgresql_database_status_args.dart';
import 'get_postgresql_database_status_result.dart';
import 'get_postgresql_databases_args.dart';
import 'get_postgresql_databases_result.dart';
import 'get_postgresql_extensions_args.dart';
import 'get_postgresql_extensions_result.dart';
import 'get_postgresql_specifications_args.dart';
import 'get_postgresql_specifications_result.dart';
import 'get_project_args.dart';
import 'get_project_result.dart';
import 'get_proxy_rule_args.dart';
import 'get_proxy_rule_result.dart';
import 'get_site_args.dart';
import 'get_site_domain_args.dart';
import 'get_site_domain_result.dart';
import 'get_site_result.dart';
import 'get_storage_bucket_args.dart';
import 'get_storage_bucket_result.dart';
import 'get_tablesdb_args.dart';
import 'get_tablesdb_result.dart';
import 'get_vectorsdb_args.dart';
import 'get_vectorsdb_result.dart';
import 'get_vectorsdb_specifications_args.dart';
import 'get_vectorsdb_specifications_result.dart';
import 'get_waf_rule_args.dart';
import 'get_waf_rule_result.dart';
import 'get_webhook_args.dart';
import 'get_webhook_result.dart';

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_analytics_property_get_analytics_property_args_doc}
/// [options] Invoke options controlling this call.
Future<GetAnalyticsPropertyResult> getAnalyticsProperty(
  GetAnalyticsPropertyArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getAnalyticsProperty:getAnalyticsProperty',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetAnalyticsPropertyResult.fromMap(result);
}

pulumi.Output<GetAnalyticsPropertyResult> getAnalyticsPropertyOutput(
  GetAnalyticsPropertyArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getAnalyticsProperty:getAnalyticsProperty',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetAnalyticsPropertyResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_auth_team_get_auth_team_args_doc}
/// [options] Invoke options controlling this call.
Future<GetAuthTeamResult> getAuthTeam(
  GetAuthTeamArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getAuthTeam:getAuthTeam',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetAuthTeamResult.fromMap(result);
}

pulumi.Output<GetAuthTeamResult> getAuthTeamOutput(
  GetAuthTeamArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getAuthTeam:getAuthTeam',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetAuthTeamResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_auth_user_get_auth_user_args_doc}
/// [options] Invoke options controlling this call.
Future<GetAuthUserResult> getAuthUser(
  GetAuthUserArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getAuthUser:getAuthUser',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetAuthUserResult.fromMap(result);
}

pulumi.Output<GetAuthUserResult> getAuthUserOutput(
  GetAuthUserArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getAuthUser:getAuthUser',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetAuthUserResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_documentsdb_get_documentsdb_args_doc}
/// [options] Invoke options controlling this call.
Future<GetDocumentsdbResult> getDocumentsdb(
  GetDocumentsdbArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getDocumentsdb:getDocumentsdb',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetDocumentsdbResult.fromMap(result);
}

pulumi.Output<GetDocumentsdbResult> getDocumentsdbOutput(
  GetDocumentsdbArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getDocumentsdb:getDocumentsdb',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetDocumentsdbResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_documentsdb_specifications_get_documentsdb_specifications_args_doc}
/// [options] Invoke options controlling this call.
Future<GetDocumentsdbSpecificationsResult> getDocumentsdbSpecifications(
  GetDocumentsdbSpecificationsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getDocumentsdbSpecifications:getDocumentsdbSpecifications',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetDocumentsdbSpecificationsResult.fromMap(result);
}

pulumi.Output<GetDocumentsdbSpecificationsResult>
getDocumentsdbSpecificationsOutput(
  GetDocumentsdbSpecificationsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getDocumentsdbSpecifications:getDocumentsdbSpecifications',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetDocumentsdbSpecificationsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_domain_get_domain_args_doc}
/// [options] Invoke options controlling this call.
Future<GetDomainResult> getDomain(
  GetDomainArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getDomain:getDomain',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetDomainResult.fromMap(result);
}

pulumi.Output<GetDomainResult> getDomainOutput(
  GetDomainArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getDomain:getDomain',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetDomainResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_escalation_get_escalation_args_doc}
/// [options] Invoke options controlling this call.
Future<GetEscalationResult> getEscalation(
  GetEscalationArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getEscalation:getEscalation',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetEscalationResult.fromMap(result);
}

pulumi.Output<GetEscalationResult> getEscalationOutput(
  GetEscalationArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getEscalation:getEscalation',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetEscalationResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_function_get_function_args_doc}
/// [options] Invoke options controlling this call.
Future<GetFunctionResult> getFunction(
  GetFunctionArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getFunction:getFunction',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetFunctionResult.fromMap(result);
}

pulumi.Output<GetFunctionResult> getFunctionOutput(
  GetFunctionArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getFunction:getFunction',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetFunctionResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_messaging_topic_get_messaging_topic_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMessagingTopicResult> getMessagingTopic(
  GetMessagingTopicArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMessagingTopic:getMessagingTopic',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMessagingTopicResult.fromMap(result);
}

pulumi.Output<GetMessagingTopicResult> getMessagingTopicOutput(
  GetMessagingTopicArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMessagingTopic:getMessagingTopic',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMessagingTopicResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mongo_backups_get_mongo_backups_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMongoBackupsResult> getMongoBackups(
  GetMongoBackupsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMongoBackups:getMongoBackups',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMongoBackupsResult.fromMap(result);
}

pulumi.Output<GetMongoBackupsResult> getMongoBackupsOutput(
  GetMongoBackupsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMongoBackups:getMongoBackups',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMongoBackupsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mongo_database_get_mongo_database_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMongoDatabaseResult> getMongoDatabase(
  GetMongoDatabaseArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMongoDatabase:getMongoDatabase',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMongoDatabaseResult.fromMap(result);
}

pulumi.Output<GetMongoDatabaseResult> getMongoDatabaseOutput(
  GetMongoDatabaseArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMongoDatabase:getMongoDatabase',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMongoDatabaseResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mongo_database_status_get_mongo_database_status_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMongoDatabaseStatusResult> getMongoDatabaseStatus(
  GetMongoDatabaseStatusArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMongoDatabaseStatus:getMongoDatabaseStatus',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMongoDatabaseStatusResult.fromMap(result);
}

pulumi.Output<GetMongoDatabaseStatusResult> getMongoDatabaseStatusOutput(
  GetMongoDatabaseStatusArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMongoDatabaseStatus:getMongoDatabaseStatus',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMongoDatabaseStatusResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mongo_databases_get_mongo_databases_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMongoDatabasesResult> getMongoDatabases(
  GetMongoDatabasesArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMongoDatabases:getMongoDatabases',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMongoDatabasesResult.fromMap(result);
}

pulumi.Output<GetMongoDatabasesResult> getMongoDatabasesOutput(
  GetMongoDatabasesArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMongoDatabases:getMongoDatabases',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMongoDatabasesResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mongo_specifications_get_mongo_specifications_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMongoSpecificationsResult> getMongoSpecifications(
  GetMongoSpecificationsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMongoSpecifications:getMongoSpecifications',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMongoSpecificationsResult.fromMap(result);
}

pulumi.Output<GetMongoSpecificationsResult> getMongoSpecificationsOutput(
  GetMongoSpecificationsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMongoSpecifications:getMongoSpecifications',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMongoSpecificationsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_monitor_get_monitor_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMonitorResult> getMonitor(
  GetMonitorArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMonitor:getMonitor',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMonitorResult.fromMap(result);
}

pulumi.Output<GetMonitorResult> getMonitorOutput(
  GetMonitorArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMonitor:getMonitor',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMonitorResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mysql_backups_get_mysql_backups_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMysqlBackupsResult> getMysqlBackups(
  GetMysqlBackupsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMysqlBackups:getMysqlBackups',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMysqlBackupsResult.fromMap(result);
}

pulumi.Output<GetMysqlBackupsResult> getMysqlBackupsOutput(
  GetMysqlBackupsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMysqlBackups:getMysqlBackups',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMysqlBackupsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mysql_database_get_mysql_database_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMysqlDatabaseResult> getMysqlDatabase(
  GetMysqlDatabaseArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMysqlDatabase:getMysqlDatabase',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMysqlDatabaseResult.fromMap(result);
}

pulumi.Output<GetMysqlDatabaseResult> getMysqlDatabaseOutput(
  GetMysqlDatabaseArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMysqlDatabase:getMysqlDatabase',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMysqlDatabaseResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mysql_database_status_get_mysql_database_status_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMysqlDatabaseStatusResult> getMysqlDatabaseStatus(
  GetMysqlDatabaseStatusArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMysqlDatabaseStatus:getMysqlDatabaseStatus',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMysqlDatabaseStatusResult.fromMap(result);
}

pulumi.Output<GetMysqlDatabaseStatusResult> getMysqlDatabaseStatusOutput(
  GetMysqlDatabaseStatusArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMysqlDatabaseStatus:getMysqlDatabaseStatus',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMysqlDatabaseStatusResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mysql_databases_get_mysql_databases_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMysqlDatabasesResult> getMysqlDatabases(
  GetMysqlDatabasesArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMysqlDatabases:getMysqlDatabases',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMysqlDatabasesResult.fromMap(result);
}

pulumi.Output<GetMysqlDatabasesResult> getMysqlDatabasesOutput(
  GetMysqlDatabasesArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMysqlDatabases:getMysqlDatabases',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMysqlDatabasesResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_mysql_specifications_get_mysql_specifications_args_doc}
/// [options] Invoke options controlling this call.
Future<GetMysqlSpecificationsResult> getMysqlSpecifications(
  GetMysqlSpecificationsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getMysqlSpecifications:getMysqlSpecifications',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetMysqlSpecificationsResult.fromMap(result);
}

pulumi.Output<GetMysqlSpecificationsResult> getMysqlSpecificationsOutput(
  GetMysqlSpecificationsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getMysqlSpecifications:getMysqlSpecifications',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetMysqlSpecificationsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_backups_get_postgresql_backups_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlBackupsResult> getPostgresqlBackups(
  GetPostgresqlBackupsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlBackups:getPostgresqlBackups',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlBackupsResult.fromMap(result);
}

pulumi.Output<GetPostgresqlBackupsResult> getPostgresqlBackupsOutput(
  GetPostgresqlBackupsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlBackups:getPostgresqlBackups',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlBackupsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_database_get_postgresql_database_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlDatabaseResult> getPostgresqlDatabase(
  GetPostgresqlDatabaseArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlDatabase:getPostgresqlDatabase',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlDatabaseResult.fromMap(result);
}

pulumi.Output<GetPostgresqlDatabaseResult> getPostgresqlDatabaseOutput(
  GetPostgresqlDatabaseArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlDatabase:getPostgresqlDatabase',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlDatabaseResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_database_status_get_postgresql_database_status_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlDatabaseStatusResult> getPostgresqlDatabaseStatus(
  GetPostgresqlDatabaseStatusArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlDatabaseStatus:getPostgresqlDatabaseStatus',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlDatabaseStatusResult.fromMap(result);
}

pulumi.Output<GetPostgresqlDatabaseStatusResult>
getPostgresqlDatabaseStatusOutput(
  GetPostgresqlDatabaseStatusArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlDatabaseStatus:getPostgresqlDatabaseStatus',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlDatabaseStatusResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_databases_get_postgresql_databases_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlDatabasesResult> getPostgresqlDatabases(
  GetPostgresqlDatabasesArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlDatabases:getPostgresqlDatabases',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlDatabasesResult.fromMap(result);
}

pulumi.Output<GetPostgresqlDatabasesResult> getPostgresqlDatabasesOutput(
  GetPostgresqlDatabasesArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlDatabases:getPostgresqlDatabases',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlDatabasesResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_extensions_get_postgresql_extensions_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlExtensionsResult> getPostgresqlExtensions(
  GetPostgresqlExtensionsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlExtensions:getPostgresqlExtensions',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlExtensionsResult.fromMap(result);
}

pulumi.Output<GetPostgresqlExtensionsResult> getPostgresqlExtensionsOutput(
  GetPostgresqlExtensionsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlExtensions:getPostgresqlExtensions',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlExtensionsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_postgresql_specifications_get_postgresql_specifications_args_doc}
/// [options] Invoke options controlling this call.
Future<GetPostgresqlSpecificationsResult> getPostgresqlSpecifications(
  GetPostgresqlSpecificationsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getPostgresqlSpecifications:getPostgresqlSpecifications',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetPostgresqlSpecificationsResult.fromMap(result);
}

pulumi.Output<GetPostgresqlSpecificationsResult>
getPostgresqlSpecificationsOutput(
  GetPostgresqlSpecificationsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getPostgresqlSpecifications:getPostgresqlSpecifications',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetPostgresqlSpecificationsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_project_get_project_args_doc}
/// [options] Invoke options controlling this call.
Future<GetProjectResult> getProject(
  GetProjectArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getProject:getProject',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetProjectResult.fromMap(result);
}

pulumi.Output<GetProjectResult> getProjectOutput(
  GetProjectArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getProject:getProject',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetProjectResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_proxy_rule_get_proxy_rule_args_doc}
/// [options] Invoke options controlling this call.
Future<GetProxyRuleResult> getProxyRule(
  GetProxyRuleArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getProxyRule:getProxyRule',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetProxyRuleResult.fromMap(result);
}

pulumi.Output<GetProxyRuleResult> getProxyRuleOutput(
  GetProxyRuleArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getProxyRule:getProxyRule',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetProxyRuleResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_site_get_site_args_doc}
/// [options] Invoke options controlling this call.
Future<GetSiteResult> getSite(
  GetSiteArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getSite:getSite',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetSiteResult.fromMap(result);
}

pulumi.Output<GetSiteResult> getSiteOutput(
  GetSiteArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getSite:getSite',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetSiteResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_site_domain_get_site_domain_args_doc}
/// [options] Invoke options controlling this call.
Future<GetSiteDomainResult> getSiteDomain(
  GetSiteDomainArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getSiteDomain:getSiteDomain',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetSiteDomainResult.fromMap(result);
}

pulumi.Output<GetSiteDomainResult> getSiteDomainOutput(
  GetSiteDomainArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getSiteDomain:getSiteDomain',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetSiteDomainResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_storage_bucket_get_storage_bucket_args_doc}
/// [options] Invoke options controlling this call.
Future<GetStorageBucketResult> getStorageBucket(
  GetStorageBucketArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getStorageBucket:getStorageBucket',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetStorageBucketResult.fromMap(result);
}

pulumi.Output<GetStorageBucketResult> getStorageBucketOutput(
  GetStorageBucketArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getStorageBucket:getStorageBucket',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetStorageBucketResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_tablesdb_get_tablesdb_args_doc}
/// [options] Invoke options controlling this call.
Future<GetTablesdbResult> getTablesdb(
  GetTablesdbArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getTablesdb:getTablesdb',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetTablesdbResult.fromMap(result);
}

pulumi.Output<GetTablesdbResult> getTablesdbOutput(
  GetTablesdbArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getTablesdb:getTablesdb',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetTablesdbResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_vectorsdb_get_vectorsdb_args_doc}
/// [options] Invoke options controlling this call.
Future<GetVectorsdbResult> getVectorsdb(
  GetVectorsdbArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getVectorsdb:getVectorsdb',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetVectorsdbResult.fromMap(result);
}

pulumi.Output<GetVectorsdbResult> getVectorsdbOutput(
  GetVectorsdbArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getVectorsdb:getVectorsdb',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetVectorsdbResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_vectorsdb_specifications_get_vectorsdb_specifications_args_doc}
/// [options] Invoke options controlling this call.
Future<GetVectorsdbSpecificationsResult> getVectorsdbSpecifications(
  GetVectorsdbSpecificationsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getVectorsdbSpecifications:getVectorsdbSpecifications',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetVectorsdbSpecificationsResult.fromMap(result);
}

pulumi.Output<GetVectorsdbSpecificationsResult>
getVectorsdbSpecificationsOutput(
  GetVectorsdbSpecificationsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getVectorsdbSpecifications:getVectorsdbSpecifications',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetVectorsdbSpecificationsResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_waf_rule_get_waf_rule_args_doc}
/// [options] Invoke options controlling this call.
Future<GetWafRuleResult> getWafRule(
  GetWafRuleArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getWafRule:getWafRule',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetWafRuleResult.fromMap(result);
}

pulumi.Output<GetWafRuleResult> getWafRuleOutput(
  GetWafRuleArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getWafRule:getWafRule',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetWafRuleResult.fromMap);
}

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_webhook_get_webhook_args_doc}
/// [options] Invoke options controlling this call.
Future<GetWebhookResult> getWebhook(
  GetWebhookArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'appwrite:index/getWebhook:getWebhook',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetWebhookResult.fromMap(result);
}

pulumi.Output<GetWebhookResult> getWebhookOutput(
  GetWebhookArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'appwrite:index/getWebhook:getWebhook',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetWebhookResult.fromMap);
}
