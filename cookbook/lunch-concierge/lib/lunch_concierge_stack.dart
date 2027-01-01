import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_components/pulumi_dart_cookbook_components.dart';
import 'package:pulumi_aws/ec2.dart' as aws_ec2;
import 'package:pulumi_aws/ecr.dart' as aws_ecr;
import 'package:pulumi_gcp/organizations.dart' as gcp_organizations;
import 'package:pulumi_gcp/pulumi_gcp.dart' as gcp;

const _region = 'asia-northeast1';
const _serviceName = 'lunch-concierge';
const _repositoryId = 'lunch-concierge';
const _vpcName = 'lunch-vpc';
const _subnetName = 'lunch-subnet';
const _subnetCidr = '10.10.0.0/24';
const _psaRangeName = 'lunch-psa-range';
const _sqlInstanceName = 'lunch-sql';
const _databaseName = 'lunch';
const _sqlClientAccountId = 'lunch-sql-client';
const _cloudSqlProxyImage =
    'gcr.io/cloud-sql-connectors/cloud-sql-proxy:2.22.1';

/// Provisions the Lunch Concierge infrastructure and application runtime.
///
/// Infrastructure-owned application values are injected into the Cloud Run
/// container as environment variables, so one image can be promoted between
/// Pulumi stacks without rewriting application source.
class LunchConciergeStack extends pulumi.Stack {
  LunchConciergeStack() {
    final config = pulumi.Config();
    final provider = cookbookProvider(config);
    if (provider == CookbookProvider.aws) {
      _createAws(config);
      return;
    }

    final gcpConfig = pulumi.Config('gcp');
    final projectId = gcpConfig.require('project');
    final region = gcpConfig.get('region') ?? _region;
    final configuredImageUri = config.get('imageUri');
    final imageTag = config.get('imageTag') ?? 'demo';
    final invokerEmail = config.require('invokerEmail');
    final projectNumber = config.get('projectNumber');

    final apiArtifactRegistry = gcp.projects.Service(
      'api-artifact-registry',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'artifactregistry.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiCloudRun = gcp.projects.Service(
      'api-cloud-run',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'run.googleapis.com'.output(),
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
      'api-service-networking',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'servicenetworking.googleapis.com'.output(),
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
    final apiVertex = gcp.projects.Service(
      'api-aiplatform',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'aiplatform.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiIap = gcp.projects.Service(
      'api-iap',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'iap.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );
    final apiDependencies = [
      apiArtifactRegistry,
      apiCloudRun,
      apiCompute,
      apiServiceNetworking,
      apiSql,
    ];

    final appImages = gcp.artifactregistry.Repository(
      'app-images',
      args: gcp.artifactregistry.RepositoryArgs(
        project: projectId.output(),
        repositoryId: _repositoryId.output(),
        format: 'DOCKER'.output(),
        location: region.output(),
        description: 'Lunch Concierge demo container images'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiArtifactRegistry]),
    );

    final imageReference =
        configuredImageUri?.output() ??
        ContainerImage(
          'app-image',
          imageName: appImages.registryUri.apply((uri) => '$uri:$imageTag'),
          context: '.'.output(),
          dockerfile: 'server/Dockerfile'.output(),
          registryServer: appImages.registryUri.apply(
            (uri) => uri.split('/').first,
          ),
          registryUsername: 'oauth2accesstoken'.output(),
          registryPassword: gcp_organizations.getClientConfigOutput().apply(
            (clientConfig) => clientConfig.accessToken ?? '',
          ),
          options: pulumi.ComponentResourceOptions(dependsOn: [appImages]),
        ).imageReference;

    final vpc = gcp.compute.Network(
      'lunch-vpc',
      args: gcp.compute.NetworkArgs(
        project: projectId.output(),
        name: _vpcName.output(),
        autoCreateSubnetworks: false.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: apiDependencies),
    );
    final subnet = gcp.compute.Subnetwork(
      'lunch-subnet',
      args: gcp.compute.SubnetworkArgs(
        project: projectId.output(),
        name: _subnetName.output(),
        region: region.output(),
        network: vpc.selfLink,
        ipCidrRange: _subnetCidr.output(),
        privateIpGoogleAccess: true.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [vpc]),
    );
    final psaRange = gcp.compute.GlobalAddress(
      'psa-range',
      args: gcp.compute.GlobalAddressArgs(
        project: projectId.output(),
        name: _psaRangeName.output(),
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

    final runtimeServiceAccount = gcp.serviceaccount.Account(
      'sql-client',
      args: gcp.serviceaccount.AccountArgs(
        project: projectId.output(),
        accountId: _sqlClientAccountId.output(),
        displayName: 'Lunch Concierge runtime and SQL client'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: apiDependencies),
    );
    final cloudSqlClientGrant = gcp.projects.IAMMember(
      'sql-client-cloudsql-client',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/cloudsql.client'.output(),
        member: runtimeServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [runtimeServiceAccount, apiSql],
      ),
    );
    final instanceUserGrant = gcp.projects.IAMMember(
      'sql-client-instance-user',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/cloudsql.instanceUser'.output(),
        member: runtimeServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [runtimeServiceAccount, apiSql],
      ),
    );
    final vertexUserGrant = gcp.projects.IAMMember(
      'sql-client-vertex-user',
      args: gcp.projects.IAMMemberArgs(
        project: projectId.output(),
        role: 'roles/aiplatform.user'.output(),
        member: runtimeServiceAccount.member,
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [runtimeServiceAccount, apiVertex],
      ),
    );

    final sql = gcp.sql.DatabaseInstance(
      'lunch-sql',
      args: gcp.sql.DatabaseInstanceArgs(
        project: projectId.output(),
        name: _sqlInstanceName.output(),
        databaseVersion: 'POSTGRES_15'.output(),
        region: region.output(),
        deletionProtection: false.output(),
        settings: gcp.sql
            .DatabaseInstanceSettings(
              tier: 'db-f1-micro'.output(),
              availabilityType: 'ZONAL'.output(),
              edition: 'ENTERPRISE'.output(),
              diskSize: 10.output(),
              diskType: 'PD_SSD'.output(),
              databaseFlags: [
                gcp.sql.DatabaseInstanceSettingsDatabaseFlag(
                  name: 'cloudsql.iam_authentication'.output(),
                  value: 'on'.output(),
                ),
              ].output(),
              ipConfiguration: gcp.sql
                  .DatabaseInstanceSettingsIpConfiguration(
                    ipv4Enabled: false.output(),
                    privateNetwork: vpc.selfLink,
                    allocatedIpRange: psaRange.name,
                  )
                  .output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiSql, psaConnection]),
    );
    final database = gcp.sql.Database(
      'lunch-database',
      args: gcp.sql.DatabaseArgs(
        project: projectId.output(),
        instance: sql.name,
        name: _databaseName.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [sql]),
    );
    final databaseUserName = _sqlClientAccountId.output().apply<String>(
      (accountId) => '$accountId@$projectId.iam',
    );
    final sqlUser = gcp.sql.User(
      'sql-client-user',
      args: gcp.sql.UserArgs(
        project: projectId.output(),
        instance: sql.name,
        name: databaseUserName,
        type: 'CLOUD_IAM_SERVICE_ACCOUNT'.output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [sql, runtimeServiceAccount, instanceUserGrant],
      ),
    );

    final lunchService = gcp.cloudrunv2.Service(
      'lunch-concierge',
      args: gcp.cloudrunv2.ServiceArgs(
        project: projectId.output(),
        name: _serviceName.output(),
        location: region.output(),
        ingress: 'INGRESS_TRAFFIC_ALL'.output(),
        iapEnabled: true.output(),
        deletionProtection: false.output(),
        template: gcp.cloudrunv2
            .ServiceTemplate(
              serviceAccount: runtimeServiceAccount.email,
              maxInstanceRequestConcurrency: 80.output(),
              timeout: '300s'.output(),
              vpcAccess: gcp.cloudrunv2
                  .ServiceTemplateVpcAccess(
                    egress: 'PRIVATE_RANGES_ONLY'.output(),
                    networkInterfaces: [
                      gcp.cloudrunv2.ServiceTemplateVpcAccessNetworkInterface(
                        network: vpc.id,
                        subnetwork: subnet.id,
                      ),
                    ].output(),
                  )
                  .output(),
              scaling: gcp.cloudrunv2
                  .ServiceTemplateScaling(
                    minInstanceCount: 0.output(),
                    maxInstanceCount: 2.output(),
                  )
                  .output(),
              containers: [
                gcp.cloudrunv2.ServiceTemplateContainer(
                  name: 'app'.output(),
                  image: imageReference,
                  envs: [
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_PROVIDER'.output(),
                      value: 'gcp'.output(),
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_AI_PROVIDER'.output(),
                      value: 'vertex'.output(),
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_PROJECT_ID'.output(),
                      value: projectId.output(),
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_REGION'.output(),
                      value: region.output(),
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_DATABASE_NAME'.output(),
                      value: database.name,
                    ),
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'LUNCH_DATABASE_USER'.output(),
                      value: databaseUserName,
                    ),
                  ].output(),
                  ports: gcp.cloudrunv2
                      .ServiceTemplateContainerPorts(
                        containerPort: 8080.output(),
                      )
                      .output(),
                  resources: gcp.cloudrunv2
                      .ServiceTemplateContainerResources(
                        limits: <String, String>{
                          'cpu': '1',
                          'memory': '512Mi',
                        }.output(),
                        cpuIdle: true.output(),
                        startupCpuBoost: true.output(),
                      )
                      .output(),
                ),
                gcp.cloudrunv2.ServiceTemplateContainer(
                  name: 'cloud-sql-proxy'.output(),
                  image: _cloudSqlProxyImage.output(),
                  args: [
                    '--private-ip',
                    '--port=5432',
                    '--auto-iam-authn',
                    '$projectId:$region:$_sqlInstanceName',
                  ].output(),
                  resources: gcp.cloudrunv2
                      .ServiceTemplateContainerResources(
                        limits: <String, String>{
                          'cpu': '0.5',
                          'memory': '256Mi',
                        }.output(),
                        cpuIdle: false.output(),
                      )
                      .output(),
                ),
              ].output(),
            )
            .output(),
        traffics: [
          gcp.cloudrunv2.ServiceTraffic(
            type: 'TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST'.output(),
            percent: 100.output(),
          ),
        ].output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [
          ...apiDependencies,
          apiVertex,
          apiIap,
          appImages,
          subnet,
          sql,
          database,
          sqlUser,
          runtimeServiceAccount,
          cloudSqlClientGrant,
          instanceUserGrant,
          vertexUserGrant,
        ],
      ),
    );
    final directInvoker = gcp.cloudrunv2.ServiceIamMember(
      'speaker-invoker',
      args: gcp.cloudrunv2.ServiceIamMemberArgs(
        project: projectId.output(),
        name: lunchService.name,
        location: region.output(),
        role: 'roles/run.invoker'.output(),
        member: 'user:$invokerEmail'.output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiCloudRun, lunchService],
      ),
    );
    final iapAccess = gcp.iap.WebCloudRunServiceIamMember(
      'speaker-iap-access',
      args: gcp.iap.WebCloudRunServiceIamMemberArgs(
        project: projectId.output(),
        cloudRunServiceName: lunchService.name,
        location: region.output(),
        role: 'roles/iap.httpsResourceAccessor'.output(),
        member: 'user:$invokerEmail'.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiIap, lunchService]),
    );
    if (projectNumber != null) {
      gcp.cloudrunv2.ServiceIamMember(
        'iap-agent-invoker',
        args: gcp.cloudrunv2.ServiceIamMemberArgs(
          project: projectId.output(),
          name: lunchService.name,
          location: region.output(),
          role: 'roles/run.invoker'.output(),
          member: projectNumber.output().apply(
            (number) =>
                'serviceAccount:service-$number@gcp-sa-iap.iam.gserviceaccount.com',
          ),
        ),
        options: pulumi.CustomResourceOptions(
          dependsOn: [apiIap, lunchService],
        ),
      );
    }

    registerOutputs({
      'provider': 'gcp'.output(),
      'project_id': projectId.output(),
      'region': region.output(),
      'service_name': lunchService.name,
      'service_uri': lunchService.uri,
      'image_reference': imageReference,
      'database_name': database.name,
      'database_user': databaseUserName,
      'database_url': databaseUserName.apply(
        (user) => 'postgresql://$user@localhost:5432/$_databaseName',
      ),
      'cloud_sql_instance_connection_name': sql.connectionName,
      'artifact_repository_name': appImages.name,
      'direct_invoker_urn': directInvoker.urn,
      'iap_access_urn': iapAccess.urn,
    });
  }

  void _createAws(pulumi.Config config) {
    final region = config.get('region') ?? 'us-east-1';
    final configuredImageUri = config.get('imageUri');
    final imageTag = config.get('imageTag') ?? 'demo';
    final aiProvider = config.get('aiProvider') ?? 'bedrock';
    final bedrockModelId =
        config.get('bedrockModelId') ?? 'amazon.nova-micro-v1:0';

    final repository = AwsContainerRepository(
      'app-images',
      repositoryName: _repositoryId.output(),
      region: region.output(),
      forceDelete: true.output(),
    );
    final authToken = aws_ecr.getAuthorizationTokenOutput(
      const aws_ecr.GetAuthorizationTokenArgs(),
    );
    final imageReference =
        configuredImageUri?.output() ??
        ContainerImage(
          'app-image',
          imageName: repository.repositoryUrl.apply((uri) => '$uri:$imageTag'),
          context: '.'.output(),
          dockerfile: 'server/Dockerfile'.output(),
          registryServer: repository.repositoryUrl.apply(
            (uri) => uri.split('/').first,
          ),
          registryUsername: authToken.apply((token) => token.userName ?? 'AWS'),
          registryPassword: authToken.apply((token) => token.password ?? ''),
          options: pulumi.ComponentResourceOptions(
            dependsOn: [repository.resource],
          ),
        ).imageReference;
    final databasePassword = pulumi.secret<String>(
      config.require('dbPassword'),
    );
    final database = AwsPostgresDatabase(
      'lunch-database',
      region: region.output(),
      databaseName: _databaseName.output(),
      username: 'lunch_app'.output(),
      password: databasePassword,
      tags: <String, String>{'app': 'lunch-concierge'}.output(),
    );
    final service = AwsEcsService(
      'lunch-concierge',
      args: AwsEcsServiceArgs(
        imageUri: imageReference,
        serviceName: _serviceName.output(),
        region: region.output(),
        repository: repository,
        environment:
            pulumi.Output.all<dynamic>([
              region.output(),
              database.databaseName,
              database.username,
              database.host,
              database.port,
            ]).apply<Map<String, String>>((values) {
              return {
                'LUNCH_PROVIDER': 'aws',
                'LUNCH_PROJECT_ID': 'aws',
                'LUNCH_REGION': values[0] as String,
                'LUNCH_DATABASE_NAME': values[1] as String,
                'LUNCH_DATABASE_USER': values[2] as String,
                'LUNCH_DATABASE_HOST': values[3] as String,
                'LUNCH_DATABASE_PORT': (values[4] as int).toString(),
                'LUNCH_DATABASE_SSL': 'true',
                'LUNCH_AI_PROVIDER': aiProvider,
                'LUNCH_BEDROCK_MODEL_ID': bedrockModelId,
              };
            }),
        enableBedrock: aiProvider == 'bedrock',
      ),
    );
    aws_ec2.SecurityGroupRule(
      'lunch-database-ingress',
      args: aws_ec2.SecurityGroupRuleArgs(
        type: 'ingress'.output(),
        protocol: 'tcp'.output(),
        fromPort: 5432.output(),
        toPort: 5432.output(),
        region: region.output(),
        securityGroupId: database.securityGroupId,
        sourceSecurityGroupId: service.serviceSecurityGroupId,
        description: 'Allow the ECS task to connect to PostgreSQL'.output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [database.resource, service],
      ),
    );

    registerOutputs({
      'provider': 'aws'.output(),
      'region': region.output(),
      'service_url': service.url,
      'image_reference': imageReference,
      'container_repository_url': service.repositoryUrl,
      'database_name': database.databaseName,
      'database_host': database.host,
      'database_user': database.username,
      'ai_provider': aiProvider.output(),
      'bedrock_model_id': bedrockModelId.output(),
    });
  }
}
