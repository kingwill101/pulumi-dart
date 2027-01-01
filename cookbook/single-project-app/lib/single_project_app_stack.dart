import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_components/pulumi_dart_cookbook_components.dart';
import 'package:pulumi_gcp/pulumi_gcp.dart' as gcp;

/// Provisions the Terradart single-project application pattern with Pulumi.
///
/// The stack keeps the upstream recipe's tiers visible: API enablement, a
/// private VPC/Service Networking chain, Cloud SQL and Secret Manager, IAM,
/// Cloud Run, and Pub/Sub plus Monitoring.
class SingleProjectAppStack extends pulumi.Stack {
  SingleProjectAppStack() {
    final config = pulumi.Config();
    final provider = cookbookProvider(config);
    if (provider == CookbookProvider.aws) {
      _createAws(config);
      return;
    }

    final gcpConfig = pulumi.Config('gcp');
    final projectId = gcpConfig.require('project');
    final region = gcpConfig.get('region') ?? 'asia-northeast1';
    final dbPassword = config.require('dbPassword');
    final alertEmail = config.require('alertEmail');
    final secretPassword = pulumi.secret<String>(dbPassword);

    final apiRun = gcp.projects.Service(
      'api-run',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'run.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiSql = gcp.projects.Service(
      'api-sql',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'sqladmin.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiPubsub = gcp.projects.Service(
      'api-pubsub',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'pubsub.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiMonitoring = gcp.projects.Service(
      'api-monitoring',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'monitoring.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiSecret = gcp.projects.Service(
      'api-secret',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'secretmanager.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiIam = gcp.projects.Service(
      'api-iam',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'iam.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiCompute = gcp.projects.Service(
      'api-compute',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'compute.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiServiceNetworking = gcp.projects.Service(
      'api-servicenetworking',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'servicenetworking.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );

    final vpc = gcp.compute.Network(
      'coffee-vpc',
      args: gcp.compute.NetworkArgs(
        project: projectId.output(),
        name: 'coffee-shop-vpc'.output(),
        autoCreateSubnetworks: false.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiCompute]),
    );
    final psaRange = gcp.compute.GlobalAddress(
      'psa-range',
      args: gcp.compute.GlobalAddressArgs(
        project: projectId.output(),
        name: 'coffee-shop-psa-range'.output(),
        addressType: 'INTERNAL'.output(),
        purpose: 'VPC_PEERING'.output(),
        prefixLength: 16.output(),
        network: vpc.selfLink,
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [vpc]),
    );
    final psaConnection = gcp.servicenetworking.Connection(
      'psa-connection',
      args: gcp.servicenetworking.ConnectionArgs(
        network: vpc.selfLink,
        service: 'servicenetworking.googleapis.com'.output(),
        reservedPeeringRanges: psaRange.name.apply((name) => <String>[name]),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiServiceNetworking, psaRange],
      ),
    );

    final sqlInstance = gcp.sql.DatabaseInstance(
      'coffee-sql',
      args: gcp.sql.DatabaseInstanceArgs(
        project: projectId.output(),
        name: 'coffee-shop-sql'.output(),
        databaseVersion: 'POSTGRES_15'.output(),
        region: region.output(),
        deletionProtection: false.output(),
        settings: gcp.sql
            .DatabaseInstanceSettings(
              tier: 'db-f1-micro'.output(),
              ipConfiguration: gcp.sql
                  .DatabaseInstanceSettingsIpConfiguration(
                    ipv4Enabled: false.output(),
                    privateNetwork: vpc.selfLink,
                  )
                  .output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiSql, psaConnection]),
    );
    final sqlDatabase = gcp.sql.Database(
      'coffee-database',
      args: gcp.sql.DatabaseArgs(
        project: projectId.output(),
        name: 'coffee_orders'.output(),
        instance: sqlInstance.name,
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [sqlInstance]),
    );
    final sqlUser = gcp.sql.User(
      'coffee-user',
      args: gcp.sql.UserArgs(
        project: projectId.output(),
        name: 'coffee_app'.output(),
        instance: sqlInstance.name,
        passwordWo: secretPassword,
        passwordWoVersion: 1.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [sqlInstance]),
    );

    final dbPasswordSecret = gcp.secretmanager.Secret(
      'db-password',
      args: gcp.secretmanager.SecretArgs(
        project: projectId.output(),
        secretId: 'coffee-shop-db-password'.output(),
        deletionProtection: false.output(),
        replication: gcp.secretmanager
            .SecretReplication(
              auto: gcp.secretmanager.SecretReplicationAuto().output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiSecret]),
    );
    final dbPasswordSecretVersion = gcp.secretmanager.SecretVersion(
      'db-password-v1',
      args: gcp.secretmanager.SecretVersionArgs(
        secret: dbPasswordSecret.id,
        secretDataWo: secretPassword,
        secretDataWoVersion: 1.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [dbPasswordSecret]),
    );

    final runServiceAccount = gcp.serviceaccount.Account(
      'run-service-account',
      args: gcp.serviceaccount.AccountArgs(
        project: projectId.output(),
        accountId: 'coffee-run-sa'.output(),
        displayName: 'Coffee Shop Cloud Run SA'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiIam]),
    );
    final sqlClientBinding = gcp.projects.IAMMember(
      'run-sa-sql-client',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/cloudsql.client'.output(),
        member: runServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiIam, runServiceAccount],
      ),
    );
    final logWriterBinding = gcp.projects.IAMMember(
      'run-sa-log-writer',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/logging.logWriter'.output(),
        member: runServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiIam, runServiceAccount],
      ),
    );
    final monitoringWriterBinding = gcp.projects.IAMMember(
      'run-sa-monitoring-writer',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/monitoring.metricWriter'.output(),
        member: runServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiIam, runServiceAccount],
      ),
    );
    final secretAccessBinding = gcp.secretmanager.SecretIamMember(
      'db-password-access',
      args: gcp.secretmanager.SecretIamMemberArgs(
        project: projectId.output(),
        secretId: dbPasswordSecret.id,
        role: 'roles/secretmanager.secretAccessor'.output(),
        member: runServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiSecret, apiIam, dbPasswordSecret, runServiceAccount],
      ),
    );

    final coffeeService = gcp.cloudrunv2.Service(
      'coffee-service',
      args: gcp.cloudrunv2.ServiceArgs(
        project: projectId.output(),
        name: 'coffee-shop'.output(),
        location: region.output(),
        ingress: 'INGRESS_TRAFFIC_ALL'.output(),
        deletionProtection: false.output(),
        template: gcp.cloudrunv2
            .ServiceTemplate(
              serviceAccount: runServiceAccount.email,
              containers: [
                gcp.cloudrunv2.ServiceTemplateContainer(
                  image: 'us-docker.pkg.dev/cloudrun/container/hello'.output(),
                  ports: gcp.cloudrunv2
                      .ServiceTemplateContainerPorts(
                        containerPort: 8080.output(),
                      )
                      .output(),
                  envs: [
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'DB_INSTANCE'.output(),
                      value: sqlInstance.connectionName,
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'DB_NAME'.output(),
                      value: sqlDatabase.name,
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'DB_USER'.output(),
                      value: 'coffee_app'.output(),
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'DB_PASSWORD'.output(),
                      valueSource: gcp.cloudrunv2
                          .ServiceTemplateContainerEnvValueSource(
                            secretKeyRef: gcp.cloudrunv2
                                .ServiceTemplateContainerEnvValueSourceSecretKeyRef(
                                  secret: dbPasswordSecret.id,
                                  version: 'latest'.output(),
                                )
                                .output(),
                          )
                          .output(),
                    ),
                  ].output(),
                ),
              ].output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [
          apiRun,
          apiSql,
          apiSecret,
          sqlInstance,
          sqlDatabase,
          sqlUser,
          dbPasswordSecretVersion,
          runServiceAccount,
          sqlClientBinding,
          logWriterBinding,
          monitoringWriterBinding,
          secretAccessBinding,
        ],
      ),
    );
    final coffeeInvoker = gcp.cloudrunv2.ServiceIamMember(
      'coffee-invoker',
      args: gcp.cloudrunv2.ServiceIamMemberArgs(
        project: projectId.output(),
        name: coffeeService.name,
        location: region.output(),
        role: 'roles/run.invoker'.output(),
        member: 'allUsers'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiRun, coffeeService]),
    );

    final orderTopic = gcp.pubsub.Topic(
      'orders-topic',
      args: gcp.pubsub.TopicArgs(
        project: projectId.output(),
        name: 'coffee-orders'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiPubsub]),
    );
    final orderSubscription = gcp.pubsub.Subscription(
      'orders-subscription',
      args: gcp.pubsub.SubscriptionArgs(
        project: projectId.output(),
        name: 'coffee-orders-sub'.output(),
        topic: orderTopic.id,
        pushConfig: gcp.pubsub
            .SubscriptionPushConfig(
              pushEndpoint: coffeeService.uri,
              oidcToken: gcp.pubsub
                  .SubscriptionPushConfigOidcToken(
                    serviceAccountEmail: runServiceAccount.email,
                  )
                  .output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiPubsub, orderTopic, coffeeService, coffeeInvoker],
      ),
    );

    final emailChannel = gcp.monitoring.NotificationChannel(
      'email-channel',
      args: gcp.monitoring.NotificationChannelArgs(
        project: projectId.output(),
        displayName: 'Coffee Shop email'.output(),
        type: 'email'.output(),
        labels: <String, String>{'email_address': alertEmail}.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiMonitoring]),
    );
    final uptimeCheck = gcp.monitoring.UptimeCheckConfig(
      'coffee-uptime',
      args: gcp.monitoring.UptimeCheckConfigArgs(
        project: projectId.output(),
        displayName: 'Coffee Shop uptime'.output(),
        timeout: '10s'.output(),
        period: '60s'.output(),
        monitoredResource: gcp.monitoring
            .UptimeCheckConfigMonitoredResource(
              type: 'uptime_url'.output(),
              labels: coffeeService.uri.apply(
                (uri) => <String, String>{'host': Uri.parse(uri).host},
              ),
            )
            .output(),
        httpCheck: gcp.monitoring
            .UptimeCheckConfigHttpCheck(
              path: '/'.output(),
              port: 443.output(),
              useSsl: true.output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiMonitoring, coffeeService],
      ),
    );
    final downAlert = gcp.monitoring.AlertPolicy(
      'coffee-down',
      args: gcp.monitoring.AlertPolicyArgs(
        project: projectId.output(),
        displayName: 'Coffee Shop down'.output(),
        combiner: 'OR'.output(),
        conditions: [
          gcp.monitoring.AlertPolicyCondition(
            displayName: 'uptime check failing'.output(),
            conditionThreshold: gcp.monitoring
                .AlertPolicyConditionConditionThreshold(
                  filter: uptimeCheck.uptimeCheckId.apply(
                    (checkId) =>
                        'metric.type="monitoring.googleapis.com/uptime_check/check_passed" '
                        'AND resource.type="uptime_url" '
                        'AND metric.labels.check_id="$checkId"',
                  ),
                  comparison: 'COMPARISON_LT'.output(),
                  thresholdValue: 1.0.output(),
                  duration: '60s'.output(),
                  aggregations: [
                    gcp.monitoring
                        .AlertPolicyConditionConditionThresholdAggregation(
                          alignmentPeriod: '60s'.output(),
                          perSeriesAligner: 'ALIGN_NEXT_OLDER'.output(),
                        ),
                  ].output(),
                )
                .output(),
          ),
        ].output(),
        notificationChannels: emailChannel.name.apply((name) => <String>[name]),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiMonitoring, emailChannel, uptimeCheck],
      ),
    );

    registerOutputs({
      'provider': 'gcp'.output(),
      'project_id': projectId.output(),
      'region': region.output(),
      'coffee_service_uri': coffeeService.uri,
      'sql_connection_name': sqlInstance.connectionName,
      'orders_topic': orderTopic.name,
      'orders_subscription': orderSubscription.name,
      'uptime_check_id': uptimeCheck.uptimeCheckId,
      'alert_policy_name': downAlert.name,
    });
  }

  void _createAws(pulumi.Config config) {
    final region = config.get('region') ?? 'us-east-1';
    final bootstrapRepository =
        config.getBoolean('bootstrapRepository') ?? false;
    final repository = AwsContainerRepository(
      'coffee-images',
      repositoryName: (config.get('repositoryName') ?? 'coffee-service')
          .output(),
      region: region.output(),
      forceDelete: true.output(),
    );
    if (bootstrapRepository) {
      registerOutputs({
        'provider': 'aws'.output(),
        'region': region.output(),
        'container_repository_url': repository.repositoryUrl,
      });
      return;
    }

    final imageUri = config.require('imageUri');
    final dbPassword = pulumi.secret<String>(config.require('dbPassword'));
    final database = AwsPostgresDatabase(
      'coffee-database',
      region: region.output(),
      databaseName: 'coffee_orders'.output(),
      username: 'coffee_app'.output(),
      password: dbPassword,
      tags: <String, String>{'app': 'single-project-app'}.output(),
    );
    final bus = AwsMessageBus(
      'orders',
      region: region.output(),
      tags: <String, String>{'app': 'single-project-app'}.output(),
    );
    final service = AwsAppRunnerService(
      'coffee-service',
      args: AwsAppRunnerServiceArgs(
        imageUri: imageUri.output(),
        serviceName: 'coffee-service'.output(),
        region: region.output(),
        repository: repository,
        environment:
            pulumi.Output.all<dynamic>([
              database.host,
              database.port,
              database.databaseName,
              database.username,
              bus.topic,
            ]).apply<Map<String, String>>((values) {
              return {
                'DB_HOST': values[0] as String,
                'DB_PORT': (values[1] as int).toString(),
                'DB_NAME': values[2] as String,
                'DB_USER': values[3] as String,
                'ORDERS_TOPIC_ARN': values[4] as String,
              };
            }),
      ),
    );

    registerOutputs({
      'provider': 'aws'.output(),
      'region': region.output(),
      'coffee_service_uri': service.url,
      'orders_topic': bus.topic,
      'orders_subscription': bus.subscription,
      'database_name': database.databaseName,
      'database_host': database.host,
    });
  }
}
