// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderEndpoint({
  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? accessanalyzer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? account,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? accountaccess,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? acm,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? acmpca,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? agentregistry,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? amg,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? amp,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? amplify,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? apigateway,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? apigatewayv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appautoscaling,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appconfig,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appfabric,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appflow,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appintegrations,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appintegrationsservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? applicationautoscaling,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? applicationinsights,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? applicationsignals,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appmesh,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appregistry,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? apprunner,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appstream,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? appsync,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? arcregionswitch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? arczonalshift,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? athena,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? auditmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? autoscaling,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? autoscalingplans,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? backup,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? batch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bcmdataexports,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? beanstalk,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bedrock,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bedrockagent,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bedrockagentcore,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bedrockdataautomation,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? bedrockruntime,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? billing,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? budgets,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ce,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? chatbot,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? chime,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? chimesdkmediapipelines,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? chimesdkvoice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cleanrooms,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloud9,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudcontrol,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudcontrolapi,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudformation,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudfront,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudfrontkeyvaluestore,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudhsm,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudhsmv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudsearch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudtrail,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchevents,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchevidently,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchlog,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchlogs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchobservabilityaccessmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchomni,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cloudwatchrum,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codeartifact,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codebuild,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codecatalyst,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codecommit,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codeconnections,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codedeploy,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codeguruprofiler,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codegurureviewer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codepipeline,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codestarconnections,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? codestarnotifications,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cognitoidentity,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cognitoidentityprovider,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cognitoidp,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? comprehend,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? computeoptimizer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? config,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? configservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? connect,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? connectcases,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? continuum,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? controltower,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? costandusagereportservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? costexplorer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? costoptimizationhub,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? cur,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? customerprofiles,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? databasemigration,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? databasemigrationservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? databrew,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dataexchange,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? datapipeline,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? datasync,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? datazone,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dax,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? deploy,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? detective,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? devicefarm,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? devopsagent,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? devopsguru,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? directconnect,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? directoryservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? directoryservicedata,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dlm,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dms,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? docdb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? docdbelastic,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? drs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ds,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dsql,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? dynamodb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ec2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ecr,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ecrpublic,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ecs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? efs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? eks,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticache,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticbeanstalk,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticloadbalancing,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticloadbalancingv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticsearch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elasticsearchservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elastictranscoder,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? elbv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? emr,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? emrcontainers,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? emrserverless,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? es,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? eventbridge,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? eventbridgev2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? events,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? evidently,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? evs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? finspace,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? firehose,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? fis,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? fms,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? fsx,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? gamelift,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? glacier,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? globalaccelerator,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? glue,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? gluedatabrew,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? grafana,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? greengrass,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? groundstation,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? guardduty,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? healthlake,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? iam,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? identitystore,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? imagebuilder,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? inspector,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? inspector2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? inspectorv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? interconnect,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? internetmonitor,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? invoicing,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? iot,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ivs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ivschat,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kafka,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kafkaconnect,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kendra,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? keyspaces,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kinesis,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kinesisanalytics,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kinesisanalyticsv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kinesisvideo,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? kms,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lakeformation,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lambda,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lambdacore,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lambdamicrovms,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lambdaweb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? launchwizard,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lex,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lexmodelbuilding,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lexmodelbuildingservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lexmodels,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lexmodelsv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lexv2models,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? licensemanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? lightsail,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? location,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? locationservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? logs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? m2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? macie2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mailmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? managedgrafana,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediaconnect,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediaconvert,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? medialive,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediapackage,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediapackagev2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediapackagevod,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mediastore,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? memorydb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mgn,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mpa,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mq,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? msk,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mwaa,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? mwaaserverless,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? neptune,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? neptunegraph,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? networkfirewall,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? networkflowmonitor,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? networkmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? networkmonitor,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? networksecuritymanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? notifications,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? notificationscontacts,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? oam,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? observabilityadmin,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? odb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? opensearch,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? opensearchingestion,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? opensearchserverless,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? opensearchservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? organizations,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? osis,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? outposts,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? paymentcryptography,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pcaconnectorad,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pcs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pinpoint,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pinpointsmsvoicev2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pipes,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? polly,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pricing,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? pricingplanmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? prometheus,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? prometheusservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? qbusiness,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? qldb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? quicksight,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ram,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rbin,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rds,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rdsdata,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rdsdataservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? recyclebin,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? redshift,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? redshiftdata,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? redshiftdataapiservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? redshiftserverless,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rekognition,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resiliencehub,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resiliencehubv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resourceexplorer2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resourcegroups,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resourcegroupstagging,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? resourcegroupstaggingapi,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rolesanywhere,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53domains,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53profiles,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53recoverycontrolconfig,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53recoveryreadiness,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? route53resolver,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? rum,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3api,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3control,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3files,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3outposts,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3tables,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? s3vectors,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sagemaker,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? savingsplans,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? scheduler,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? schemas,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? secretsmanager,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? securityhub,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? securityir,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? securitylake,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? serverlessapplicationrepository,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? serverlessapprepo,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? serverlessrepo,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? servicecatalog,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? servicecatalogappregistry,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? servicediscovery,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? servicequotas,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ses,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sesv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sfn,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? shield,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? signer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sns,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sqs,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssm,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssmcontacts,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssmincidents,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssmquicksetup,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssmsap,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sso,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? ssoadmin,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? stepfunctions,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? storagegateway,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? sts,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? swf,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? synthetics,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? taxsettings,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? timestreaminfluxdb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? timestreamquery,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? timestreamwrite,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? transcribe,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? transcribeservice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? transfer,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? uxc,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? verifiedpermissions,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? vpclattice,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? waf,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? wafregional,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? wafv2,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? wellarchitected,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? workmail,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? workspaces,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? workspacesweb,

  /// Use this to override the default service endpoint URL
  final pulumi.Input<String?>? xray,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessanalyzer': ?accessanalyzer,
      'account': ?account,
      'accountaccess': ?accountaccess,
      'acm': ?acm,
      'acmpca': ?acmpca,
      'agentregistry': ?agentregistry,
      'amg': ?amg,
      'amp': ?amp,
      'amplify': ?amplify,
      'apigateway': ?apigateway,
      'apigatewayv2': ?apigatewayv2,
      'appautoscaling': ?appautoscaling,
      'appconfig': ?appconfig,
      'appfabric': ?appfabric,
      'appflow': ?appflow,
      'appintegrations': ?appintegrations,
      'appintegrationsservice': ?appintegrationsservice,
      'applicationautoscaling': ?applicationautoscaling,
      'applicationinsights': ?applicationinsights,
      'applicationsignals': ?applicationsignals,
      'appmesh': ?appmesh,
      'appregistry': ?appregistry,
      'apprunner': ?apprunner,
      'appstream': ?appstream,
      'appsync': ?appsync,
      'arcregionswitch': ?arcregionswitch,
      'arczonalshift': ?arczonalshift,
      'athena': ?athena,
      'auditmanager': ?auditmanager,
      'autoscaling': ?autoscaling,
      'autoscalingplans': ?autoscalingplans,
      'backup': ?backup,
      'batch': ?batch,
      'bcmdataexports': ?bcmdataexports,
      'beanstalk': ?beanstalk,
      'bedrock': ?bedrock,
      'bedrockagent': ?bedrockagent,
      'bedrockagentcore': ?bedrockagentcore,
      'bedrockdataautomation': ?bedrockdataautomation,
      'bedrockruntime': ?bedrockruntime,
      'billing': ?billing,
      'budgets': ?budgets,
      'ce': ?ce,
      'chatbot': ?chatbot,
      'chime': ?chime,
      'chimesdkmediapipelines': ?chimesdkmediapipelines,
      'chimesdkvoice': ?chimesdkvoice,
      'cleanrooms': ?cleanrooms,
      'cloud9': ?cloud9,
      'cloudcontrol': ?cloudcontrol,
      'cloudcontrolapi': ?cloudcontrolapi,
      'cloudformation': ?cloudformation,
      'cloudfront': ?cloudfront,
      'cloudfrontkeyvaluestore': ?cloudfrontkeyvaluestore,
      'cloudhsm': ?cloudhsm,
      'cloudhsmv2': ?cloudhsmv2,
      'cloudsearch': ?cloudsearch,
      'cloudtrail': ?cloudtrail,
      'cloudwatch': ?cloudwatch,
      'cloudwatchevents': ?cloudwatchevents,
      'cloudwatchevidently': ?cloudwatchevidently,
      'cloudwatchlog': ?cloudwatchlog,
      'cloudwatchlogs': ?cloudwatchlogs,
      'cloudwatchobservabilityaccessmanager':
          ?cloudwatchobservabilityaccessmanager,
      'cloudwatchomni': ?cloudwatchomni,
      'cloudwatchrum': ?cloudwatchrum,
      'codeartifact': ?codeartifact,
      'codebuild': ?codebuild,
      'codecatalyst': ?codecatalyst,
      'codecommit': ?codecommit,
      'codeconnections': ?codeconnections,
      'codedeploy': ?codedeploy,
      'codeguruprofiler': ?codeguruprofiler,
      'codegurureviewer': ?codegurureviewer,
      'codepipeline': ?codepipeline,
      'codestarconnections': ?codestarconnections,
      'codestarnotifications': ?codestarnotifications,
      'cognitoidentity': ?cognitoidentity,
      'cognitoidentityprovider': ?cognitoidentityprovider,
      'cognitoidp': ?cognitoidp,
      'comprehend': ?comprehend,
      'computeoptimizer': ?computeoptimizer,
      'config': ?config,
      'configservice': ?configservice,
      'connect': ?connect,
      'connectcases': ?connectcases,
      'continuum': ?continuum,
      'controltower': ?controltower,
      'costandusagereportservice': ?costandusagereportservice,
      'costexplorer': ?costexplorer,
      'costoptimizationhub': ?costoptimizationhub,
      'cur': ?cur,
      'customerprofiles': ?customerprofiles,
      'databasemigration': ?databasemigration,
      'databasemigrationservice': ?databasemigrationservice,
      'databrew': ?databrew,
      'dataexchange': ?dataexchange,
      'datapipeline': ?datapipeline,
      'datasync': ?datasync,
      'datazone': ?datazone,
      'dax': ?dax,
      'deploy': ?deploy,
      'detective': ?detective,
      'devicefarm': ?devicefarm,
      'devopsagent': ?devopsagent,
      'devopsguru': ?devopsguru,
      'directconnect': ?directconnect,
      'directoryservice': ?directoryservice,
      'directoryservicedata': ?directoryservicedata,
      'dlm': ?dlm,
      'dms': ?dms,
      'docdb': ?docdb,
      'docdbelastic': ?docdbelastic,
      'drs': ?drs,
      'ds': ?ds,
      'dsql': ?dsql,
      'dynamodb': ?dynamodb,
      'ec2': ?ec2,
      'ecr': ?ecr,
      'ecrpublic': ?ecrpublic,
      'ecs': ?ecs,
      'efs': ?efs,
      'eks': ?eks,
      'elasticache': ?elasticache,
      'elasticbeanstalk': ?elasticbeanstalk,
      'elasticloadbalancing': ?elasticloadbalancing,
      'elasticloadbalancingv2': ?elasticloadbalancingv2,
      'elasticsearch': ?elasticsearch,
      'elasticsearchservice': ?elasticsearchservice,
      'elastictranscoder': ?elastictranscoder,
      'elb': ?elb,
      'elbv2': ?elbv2,
      'emr': ?emr,
      'emrcontainers': ?emrcontainers,
      'emrserverless': ?emrserverless,
      'es': ?es,
      'eventbridge': ?eventbridge,
      'eventbridgev2': ?eventbridgev2,
      'events': ?events,
      'evidently': ?evidently,
      'evs': ?evs,
      'finspace': ?finspace,
      'firehose': ?firehose,
      'fis': ?fis,
      'fms': ?fms,
      'fsx': ?fsx,
      'gamelift': ?gamelift,
      'glacier': ?glacier,
      'globalaccelerator': ?globalaccelerator,
      'glue': ?glue,
      'gluedatabrew': ?gluedatabrew,
      'grafana': ?grafana,
      'greengrass': ?greengrass,
      'groundstation': ?groundstation,
      'guardduty': ?guardduty,
      'healthlake': ?healthlake,
      'iam': ?iam,
      'identitystore': ?identitystore,
      'imagebuilder': ?imagebuilder,
      'inspector': ?inspector,
      'inspector2': ?inspector2,
      'inspectorv2': ?inspectorv2,
      'interconnect': ?interconnect,
      'internetmonitor': ?internetmonitor,
      'invoicing': ?invoicing,
      'iot': ?iot,
      'ivs': ?ivs,
      'ivschat': ?ivschat,
      'kafka': ?kafka,
      'kafkaconnect': ?kafkaconnect,
      'kendra': ?kendra,
      'keyspaces': ?keyspaces,
      'kinesis': ?kinesis,
      'kinesisanalytics': ?kinesisanalytics,
      'kinesisanalyticsv2': ?kinesisanalyticsv2,
      'kinesisvideo': ?kinesisvideo,
      'kms': ?kms,
      'lakeformation': ?lakeformation,
      'lambda': ?lambda,
      'lambdacore': ?lambdacore,
      'lambdamicrovms': ?lambdamicrovms,
      'lambdaweb': ?lambdaweb,
      'launchwizard': ?launchwizard,
      'lex': ?lex,
      'lexmodelbuilding': ?lexmodelbuilding,
      'lexmodelbuildingservice': ?lexmodelbuildingservice,
      'lexmodels': ?lexmodels,
      'lexmodelsv2': ?lexmodelsv2,
      'lexv2models': ?lexv2models,
      'licensemanager': ?licensemanager,
      'lightsail': ?lightsail,
      'location': ?location,
      'locationservice': ?locationservice,
      'logs': ?logs,
      'm2': ?m2,
      'macie2': ?macie2,
      'mailmanager': ?mailmanager,
      'managedgrafana': ?managedgrafana,
      'mediaconnect': ?mediaconnect,
      'mediaconvert': ?mediaconvert,
      'medialive': ?medialive,
      'mediapackage': ?mediapackage,
      'mediapackagev2': ?mediapackagev2,
      'mediapackagevod': ?mediapackagevod,
      'mediastore': ?mediastore,
      'memorydb': ?memorydb,
      'mgn': ?mgn,
      'mpa': ?mpa,
      'mq': ?mq,
      'msk': ?msk,
      'mwaa': ?mwaa,
      'mwaaserverless': ?mwaaserverless,
      'neptune': ?neptune,
      'neptunegraph': ?neptunegraph,
      'networkfirewall': ?networkfirewall,
      'networkflowmonitor': ?networkflowmonitor,
      'networkmanager': ?networkmanager,
      'networkmonitor': ?networkmonitor,
      'networksecuritymanager': ?networksecuritymanager,
      'notifications': ?notifications,
      'notificationscontacts': ?notificationscontacts,
      'oam': ?oam,
      'observabilityadmin': ?observabilityadmin,
      'odb': ?odb,
      'opensearch': ?opensearch,
      'opensearchingestion': ?opensearchingestion,
      'opensearchserverless': ?opensearchserverless,
      'opensearchservice': ?opensearchservice,
      'organizations': ?organizations,
      'osis': ?osis,
      'outposts': ?outposts,
      'paymentcryptography': ?paymentcryptography,
      'pcaconnectorad': ?pcaconnectorad,
      'pcs': ?pcs,
      'pinpoint': ?pinpoint,
      'pinpointsmsvoicev2': ?pinpointsmsvoicev2,
      'pipes': ?pipes,
      'polly': ?polly,
      'pricing': ?pricing,
      'pricingplanmanager': ?pricingplanmanager,
      'prometheus': ?prometheus,
      'prometheusservice': ?prometheusservice,
      'qbusiness': ?qbusiness,
      'qldb': ?qldb,
      'quicksight': ?quicksight,
      'ram': ?ram,
      'rbin': ?rbin,
      'rds': ?rds,
      'rdsdata': ?rdsdata,
      'rdsdataservice': ?rdsdataservice,
      'recyclebin': ?recyclebin,
      'redshift': ?redshift,
      'redshiftdata': ?redshiftdata,
      'redshiftdataapiservice': ?redshiftdataapiservice,
      'redshiftserverless': ?redshiftserverless,
      'rekognition': ?rekognition,
      'resiliencehub': ?resiliencehub,
      'resiliencehubv2': ?resiliencehubv2,
      'resourceexplorer2': ?resourceexplorer2,
      'resourcegroups': ?resourcegroups,
      'resourcegroupstagging': ?resourcegroupstagging,
      'resourcegroupstaggingapi': ?resourcegroupstaggingapi,
      'rolesanywhere': ?rolesanywhere,
      'route53': ?route53,
      'route53domains': ?route53domains,
      'route53profiles': ?route53profiles,
      'route53recoverycontrolconfig': ?route53recoverycontrolconfig,
      'route53recoveryreadiness': ?route53recoveryreadiness,
      'route53resolver': ?route53resolver,
      'rum': ?rum,
      's3': ?s3,
      's3api': ?s3api,
      's3control': ?s3control,
      's3files': ?s3files,
      's3outposts': ?s3outposts,
      's3tables': ?s3tables,
      's3vectors': ?s3vectors,
      'sagemaker': ?sagemaker,
      'savingsplans': ?savingsplans,
      'scheduler': ?scheduler,
      'schemas': ?schemas,
      'secretsmanager': ?secretsmanager,
      'securityhub': ?securityhub,
      'securityir': ?securityir,
      'securitylake': ?securitylake,
      'serverlessapplicationrepository': ?serverlessapplicationrepository,
      'serverlessapprepo': ?serverlessapprepo,
      'serverlessrepo': ?serverlessrepo,
      'servicecatalog': ?servicecatalog,
      'servicecatalogappregistry': ?servicecatalogappregistry,
      'servicediscovery': ?servicediscovery,
      'servicequotas': ?servicequotas,
      'ses': ?ses,
      'sesv2': ?sesv2,
      'sfn': ?sfn,
      'shield': ?shield,
      'signer': ?signer,
      'sns': ?sns,
      'sqs': ?sqs,
      'ssm': ?ssm,
      'ssmcontacts': ?ssmcontacts,
      'ssmincidents': ?ssmincidents,
      'ssmquicksetup': ?ssmquicksetup,
      'ssmsap': ?ssmsap,
      'sso': ?sso,
      'ssoadmin': ?ssoadmin,
      'stepfunctions': ?stepfunctions,
      'storagegateway': ?storagegateway,
      'sts': ?sts,
      'swf': ?swf,
      'synthetics': ?synthetics,
      'taxsettings': ?taxsettings,
      'timestreaminfluxdb': ?timestreaminfluxdb,
      'timestreamquery': ?timestreamquery,
      'timestreamwrite': ?timestreamwrite,
      'transcribe': ?transcribe,
      'transcribeservice': ?transcribeservice,
      'transfer': ?transfer,
      'uxc': ?uxc,
      'verifiedpermissions': ?verifiedpermissions,
      'vpclattice': ?vpclattice,
      'waf': ?waf,
      'wafregional': ?wafregional,
      'wafv2': ?wafv2,
      'wellarchitected': ?wellarchitected,
      'workmail': ?workmail,
      'workspaces': ?workspaces,
      'workspacesweb': ?workspacesweb,
      'xray': ?xray,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessanalyzer: pulumi.decodeOptionalInput(
        map['accessanalyzer'],
        pulumi.decodeString,
      ),
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeString),
      accountaccess: pulumi.decodeOptionalInput(
        map['accountaccess'],
        pulumi.decodeString,
      ),
      acm: pulumi.decodeOptionalInput(map['acm'], pulumi.decodeString),
      acmpca: pulumi.decodeOptionalInput(map['acmpca'], pulumi.decodeString),
      agentregistry: pulumi.decodeOptionalInput(
        map['agentregistry'],
        pulumi.decodeString,
      ),
      amg: pulumi.decodeOptionalInput(map['amg'], pulumi.decodeString),
      amp: pulumi.decodeOptionalInput(map['amp'], pulumi.decodeString),
      amplify: pulumi.decodeOptionalInput(map['amplify'], pulumi.decodeString),
      apigateway: pulumi.decodeOptionalInput(
        map['apigateway'],
        pulumi.decodeString,
      ),
      apigatewayv2: pulumi.decodeOptionalInput(
        map['apigatewayv2'],
        pulumi.decodeString,
      ),
      appautoscaling: pulumi.decodeOptionalInput(
        map['appautoscaling'],
        pulumi.decodeString,
      ),
      appconfig: pulumi.decodeOptionalInput(
        map['appconfig'],
        pulumi.decodeString,
      ),
      appfabric: pulumi.decodeOptionalInput(
        map['appfabric'],
        pulumi.decodeString,
      ),
      appflow: pulumi.decodeOptionalInput(map['appflow'], pulumi.decodeString),
      appintegrations: pulumi.decodeOptionalInput(
        map['appintegrations'],
        pulumi.decodeString,
      ),
      appintegrationsservice: pulumi.decodeOptionalInput(
        map['appintegrationsservice'],
        pulumi.decodeString,
      ),
      applicationautoscaling: pulumi.decodeOptionalInput(
        map['applicationautoscaling'],
        pulumi.decodeString,
      ),
      applicationinsights: pulumi.decodeOptionalInput(
        map['applicationinsights'],
        pulumi.decodeString,
      ),
      applicationsignals: pulumi.decodeOptionalInput(
        map['applicationsignals'],
        pulumi.decodeString,
      ),
      appmesh: pulumi.decodeOptionalInput(map['appmesh'], pulumi.decodeString),
      appregistry: pulumi.decodeOptionalInput(
        map['appregistry'],
        pulumi.decodeString,
      ),
      apprunner: pulumi.decodeOptionalInput(
        map['apprunner'],
        pulumi.decodeString,
      ),
      appstream: pulumi.decodeOptionalInput(
        map['appstream'],
        pulumi.decodeString,
      ),
      appsync: pulumi.decodeOptionalInput(map['appsync'], pulumi.decodeString),
      arcregionswitch: pulumi.decodeOptionalInput(
        map['arcregionswitch'],
        pulumi.decodeString,
      ),
      arczonalshift: pulumi.decodeOptionalInput(
        map['arczonalshift'],
        pulumi.decodeString,
      ),
      athena: pulumi.decodeOptionalInput(map['athena'], pulumi.decodeString),
      auditmanager: pulumi.decodeOptionalInput(
        map['auditmanager'],
        pulumi.decodeString,
      ),
      autoscaling: pulumi.decodeOptionalInput(
        map['autoscaling'],
        pulumi.decodeString,
      ),
      autoscalingplans: pulumi.decodeOptionalInput(
        map['autoscalingplans'],
        pulumi.decodeString,
      ),
      backup: pulumi.decodeOptionalInput(map['backup'], pulumi.decodeString),
      batch: pulumi.decodeOptionalInput(map['batch'], pulumi.decodeString),
      bcmdataexports: pulumi.decodeOptionalInput(
        map['bcmdataexports'],
        pulumi.decodeString,
      ),
      beanstalk: pulumi.decodeOptionalInput(
        map['beanstalk'],
        pulumi.decodeString,
      ),
      bedrock: pulumi.decodeOptionalInput(map['bedrock'], pulumi.decodeString),
      bedrockagent: pulumi.decodeOptionalInput(
        map['bedrockagent'],
        pulumi.decodeString,
      ),
      bedrockagentcore: pulumi.decodeOptionalInput(
        map['bedrockagentcore'],
        pulumi.decodeString,
      ),
      bedrockdataautomation: pulumi.decodeOptionalInput(
        map['bedrockdataautomation'],
        pulumi.decodeString,
      ),
      bedrockruntime: pulumi.decodeOptionalInput(
        map['bedrockruntime'],
        pulumi.decodeString,
      ),
      billing: pulumi.decodeOptionalInput(map['billing'], pulumi.decodeString),
      budgets: pulumi.decodeOptionalInput(map['budgets'], pulumi.decodeString),
      ce: pulumi.decodeOptionalInput(map['ce'], pulumi.decodeString),
      chatbot: pulumi.decodeOptionalInput(map['chatbot'], pulumi.decodeString),
      chime: pulumi.decodeOptionalInput(map['chime'], pulumi.decodeString),
      chimesdkmediapipelines: pulumi.decodeOptionalInput(
        map['chimesdkmediapipelines'],
        pulumi.decodeString,
      ),
      chimesdkvoice: pulumi.decodeOptionalInput(
        map['chimesdkvoice'],
        pulumi.decodeString,
      ),
      cleanrooms: pulumi.decodeOptionalInput(
        map['cleanrooms'],
        pulumi.decodeString,
      ),
      cloud9: pulumi.decodeOptionalInput(map['cloud9'], pulumi.decodeString),
      cloudcontrol: pulumi.decodeOptionalInput(
        map['cloudcontrol'],
        pulumi.decodeString,
      ),
      cloudcontrolapi: pulumi.decodeOptionalInput(
        map['cloudcontrolapi'],
        pulumi.decodeString,
      ),
      cloudformation: pulumi.decodeOptionalInput(
        map['cloudformation'],
        pulumi.decodeString,
      ),
      cloudfront: pulumi.decodeOptionalInput(
        map['cloudfront'],
        pulumi.decodeString,
      ),
      cloudfrontkeyvaluestore: pulumi.decodeOptionalInput(
        map['cloudfrontkeyvaluestore'],
        pulumi.decodeString,
      ),
      cloudhsm: pulumi.decodeOptionalInput(
        map['cloudhsm'],
        pulumi.decodeString,
      ),
      cloudhsmv2: pulumi.decodeOptionalInput(
        map['cloudhsmv2'],
        pulumi.decodeString,
      ),
      cloudsearch: pulumi.decodeOptionalInput(
        map['cloudsearch'],
        pulumi.decodeString,
      ),
      cloudtrail: pulumi.decodeOptionalInput(
        map['cloudtrail'],
        pulumi.decodeString,
      ),
      cloudwatch: pulumi.decodeOptionalInput(
        map['cloudwatch'],
        pulumi.decodeString,
      ),
      cloudwatchevents: pulumi.decodeOptionalInput(
        map['cloudwatchevents'],
        pulumi.decodeString,
      ),
      cloudwatchevidently: pulumi.decodeOptionalInput(
        map['cloudwatchevidently'],
        pulumi.decodeString,
      ),
      cloudwatchlog: pulumi.decodeOptionalInput(
        map['cloudwatchlog'],
        pulumi.decodeString,
      ),
      cloudwatchlogs: pulumi.decodeOptionalInput(
        map['cloudwatchlogs'],
        pulumi.decodeString,
      ),
      cloudwatchobservabilityaccessmanager: pulumi.decodeOptionalInput(
        map['cloudwatchobservabilityaccessmanager'],
        pulumi.decodeString,
      ),
      cloudwatchomni: pulumi.decodeOptionalInput(
        map['cloudwatchomni'],
        pulumi.decodeString,
      ),
      cloudwatchrum: pulumi.decodeOptionalInput(
        map['cloudwatchrum'],
        pulumi.decodeString,
      ),
      codeartifact: pulumi.decodeOptionalInput(
        map['codeartifact'],
        pulumi.decodeString,
      ),
      codebuild: pulumi.decodeOptionalInput(
        map['codebuild'],
        pulumi.decodeString,
      ),
      codecatalyst: pulumi.decodeOptionalInput(
        map['codecatalyst'],
        pulumi.decodeString,
      ),
      codecommit: pulumi.decodeOptionalInput(
        map['codecommit'],
        pulumi.decodeString,
      ),
      codeconnections: pulumi.decodeOptionalInput(
        map['codeconnections'],
        pulumi.decodeString,
      ),
      codedeploy: pulumi.decodeOptionalInput(
        map['codedeploy'],
        pulumi.decodeString,
      ),
      codeguruprofiler: pulumi.decodeOptionalInput(
        map['codeguruprofiler'],
        pulumi.decodeString,
      ),
      codegurureviewer: pulumi.decodeOptionalInput(
        map['codegurureviewer'],
        pulumi.decodeString,
      ),
      codepipeline: pulumi.decodeOptionalInput(
        map['codepipeline'],
        pulumi.decodeString,
      ),
      codestarconnections: pulumi.decodeOptionalInput(
        map['codestarconnections'],
        pulumi.decodeString,
      ),
      codestarnotifications: pulumi.decodeOptionalInput(
        map['codestarnotifications'],
        pulumi.decodeString,
      ),
      cognitoidentity: pulumi.decodeOptionalInput(
        map['cognitoidentity'],
        pulumi.decodeString,
      ),
      cognitoidentityprovider: pulumi.decodeOptionalInput(
        map['cognitoidentityprovider'],
        pulumi.decodeString,
      ),
      cognitoidp: pulumi.decodeOptionalInput(
        map['cognitoidp'],
        pulumi.decodeString,
      ),
      comprehend: pulumi.decodeOptionalInput(
        map['comprehend'],
        pulumi.decodeString,
      ),
      computeoptimizer: pulumi.decodeOptionalInput(
        map['computeoptimizer'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalInput(map['config'], pulumi.decodeString),
      configservice: pulumi.decodeOptionalInput(
        map['configservice'],
        pulumi.decodeString,
      ),
      connect: pulumi.decodeOptionalInput(map['connect'], pulumi.decodeString),
      connectcases: pulumi.decodeOptionalInput(
        map['connectcases'],
        pulumi.decodeString,
      ),
      continuum: pulumi.decodeOptionalInput(
        map['continuum'],
        pulumi.decodeString,
      ),
      controltower: pulumi.decodeOptionalInput(
        map['controltower'],
        pulumi.decodeString,
      ),
      costandusagereportservice: pulumi.decodeOptionalInput(
        map['costandusagereportservice'],
        pulumi.decodeString,
      ),
      costexplorer: pulumi.decodeOptionalInput(
        map['costexplorer'],
        pulumi.decodeString,
      ),
      costoptimizationhub: pulumi.decodeOptionalInput(
        map['costoptimizationhub'],
        pulumi.decodeString,
      ),
      cur: pulumi.decodeOptionalInput(map['cur'], pulumi.decodeString),
      customerprofiles: pulumi.decodeOptionalInput(
        map['customerprofiles'],
        pulumi.decodeString,
      ),
      databasemigration: pulumi.decodeOptionalInput(
        map['databasemigration'],
        pulumi.decodeString,
      ),
      databasemigrationservice: pulumi.decodeOptionalInput(
        map['databasemigrationservice'],
        pulumi.decodeString,
      ),
      databrew: pulumi.decodeOptionalInput(
        map['databrew'],
        pulumi.decodeString,
      ),
      dataexchange: pulumi.decodeOptionalInput(
        map['dataexchange'],
        pulumi.decodeString,
      ),
      datapipeline: pulumi.decodeOptionalInput(
        map['datapipeline'],
        pulumi.decodeString,
      ),
      datasync: pulumi.decodeOptionalInput(
        map['datasync'],
        pulumi.decodeString,
      ),
      datazone: pulumi.decodeOptionalInput(
        map['datazone'],
        pulumi.decodeString,
      ),
      dax: pulumi.decodeOptionalInput(map['dax'], pulumi.decodeString),
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeString),
      detective: pulumi.decodeOptionalInput(
        map['detective'],
        pulumi.decodeString,
      ),
      devicefarm: pulumi.decodeOptionalInput(
        map['devicefarm'],
        pulumi.decodeString,
      ),
      devopsagent: pulumi.decodeOptionalInput(
        map['devopsagent'],
        pulumi.decodeString,
      ),
      devopsguru: pulumi.decodeOptionalInput(
        map['devopsguru'],
        pulumi.decodeString,
      ),
      directconnect: pulumi.decodeOptionalInput(
        map['directconnect'],
        pulumi.decodeString,
      ),
      directoryservice: pulumi.decodeOptionalInput(
        map['directoryservice'],
        pulumi.decodeString,
      ),
      directoryservicedata: pulumi.decodeOptionalInput(
        map['directoryservicedata'],
        pulumi.decodeString,
      ),
      dlm: pulumi.decodeOptionalInput(map['dlm'], pulumi.decodeString),
      dms: pulumi.decodeOptionalInput(map['dms'], pulumi.decodeString),
      docdb: pulumi.decodeOptionalInput(map['docdb'], pulumi.decodeString),
      docdbelastic: pulumi.decodeOptionalInput(
        map['docdbelastic'],
        pulumi.decodeString,
      ),
      drs: pulumi.decodeOptionalInput(map['drs'], pulumi.decodeString),
      ds: pulumi.decodeOptionalInput(map['ds'], pulumi.decodeString),
      dsql: pulumi.decodeOptionalInput(map['dsql'], pulumi.decodeString),
      dynamodb: pulumi.decodeOptionalInput(
        map['dynamodb'],
        pulumi.decodeString,
      ),
      ec2: pulumi.decodeOptionalInput(map['ec2'], pulumi.decodeString),
      ecr: pulumi.decodeOptionalInput(map['ecr'], pulumi.decodeString),
      ecrpublic: pulumi.decodeOptionalInput(
        map['ecrpublic'],
        pulumi.decodeString,
      ),
      ecs: pulumi.decodeOptionalInput(map['ecs'], pulumi.decodeString),
      efs: pulumi.decodeOptionalInput(map['efs'], pulumi.decodeString),
      eks: pulumi.decodeOptionalInput(map['eks'], pulumi.decodeString),
      elasticache: pulumi.decodeOptionalInput(
        map['elasticache'],
        pulumi.decodeString,
      ),
      elasticbeanstalk: pulumi.decodeOptionalInput(
        map['elasticbeanstalk'],
        pulumi.decodeString,
      ),
      elasticloadbalancing: pulumi.decodeOptionalInput(
        map['elasticloadbalancing'],
        pulumi.decodeString,
      ),
      elasticloadbalancingv2: pulumi.decodeOptionalInput(
        map['elasticloadbalancingv2'],
        pulumi.decodeString,
      ),
      elasticsearch: pulumi.decodeOptionalInput(
        map['elasticsearch'],
        pulumi.decodeString,
      ),
      elasticsearchservice: pulumi.decodeOptionalInput(
        map['elasticsearchservice'],
        pulumi.decodeString,
      ),
      elastictranscoder: pulumi.decodeOptionalInput(
        map['elastictranscoder'],
        pulumi.decodeString,
      ),
      elb: pulumi.decodeOptionalInput(map['elb'], pulumi.decodeString),
      elbv2: pulumi.decodeOptionalInput(map['elbv2'], pulumi.decodeString),
      emr: pulumi.decodeOptionalInput(map['emr'], pulumi.decodeString),
      emrcontainers: pulumi.decodeOptionalInput(
        map['emrcontainers'],
        pulumi.decodeString,
      ),
      emrserverless: pulumi.decodeOptionalInput(
        map['emrserverless'],
        pulumi.decodeString,
      ),
      es: pulumi.decodeOptionalInput(map['es'], pulumi.decodeString),
      eventbridge: pulumi.decodeOptionalInput(
        map['eventbridge'],
        pulumi.decodeString,
      ),
      eventbridgev2: pulumi.decodeOptionalInput(
        map['eventbridgev2'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptionalInput(map['events'], pulumi.decodeString),
      evidently: pulumi.decodeOptionalInput(
        map['evidently'],
        pulumi.decodeString,
      ),
      evs: pulumi.decodeOptionalInput(map['evs'], pulumi.decodeString),
      finspace: pulumi.decodeOptionalInput(
        map['finspace'],
        pulumi.decodeString,
      ),
      firehose: pulumi.decodeOptionalInput(
        map['firehose'],
        pulumi.decodeString,
      ),
      fis: pulumi.decodeOptionalInput(map['fis'], pulumi.decodeString),
      fms: pulumi.decodeOptionalInput(map['fms'], pulumi.decodeString),
      fsx: pulumi.decodeOptionalInput(map['fsx'], pulumi.decodeString),
      gamelift: pulumi.decodeOptionalInput(
        map['gamelift'],
        pulumi.decodeString,
      ),
      glacier: pulumi.decodeOptionalInput(map['glacier'], pulumi.decodeString),
      globalaccelerator: pulumi.decodeOptionalInput(
        map['globalaccelerator'],
        pulumi.decodeString,
      ),
      glue: pulumi.decodeOptionalInput(map['glue'], pulumi.decodeString),
      gluedatabrew: pulumi.decodeOptionalInput(
        map['gluedatabrew'],
        pulumi.decodeString,
      ),
      grafana: pulumi.decodeOptionalInput(map['grafana'], pulumi.decodeString),
      greengrass: pulumi.decodeOptionalInput(
        map['greengrass'],
        pulumi.decodeString,
      ),
      groundstation: pulumi.decodeOptionalInput(
        map['groundstation'],
        pulumi.decodeString,
      ),
      guardduty: pulumi.decodeOptionalInput(
        map['guardduty'],
        pulumi.decodeString,
      ),
      healthlake: pulumi.decodeOptionalInput(
        map['healthlake'],
        pulumi.decodeString,
      ),
      iam: pulumi.decodeOptionalInput(map['iam'], pulumi.decodeString),
      identitystore: pulumi.decodeOptionalInput(
        map['identitystore'],
        pulumi.decodeString,
      ),
      imagebuilder: pulumi.decodeOptionalInput(
        map['imagebuilder'],
        pulumi.decodeString,
      ),
      inspector: pulumi.decodeOptionalInput(
        map['inspector'],
        pulumi.decodeString,
      ),
      inspector2: pulumi.decodeOptionalInput(
        map['inspector2'],
        pulumi.decodeString,
      ),
      inspectorv2: pulumi.decodeOptionalInput(
        map['inspectorv2'],
        pulumi.decodeString,
      ),
      interconnect: pulumi.decodeOptionalInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      internetmonitor: pulumi.decodeOptionalInput(
        map['internetmonitor'],
        pulumi.decodeString,
      ),
      invoicing: pulumi.decodeOptionalInput(
        map['invoicing'],
        pulumi.decodeString,
      ),
      iot: pulumi.decodeOptionalInput(map['iot'], pulumi.decodeString),
      ivs: pulumi.decodeOptionalInput(map['ivs'], pulumi.decodeString),
      ivschat: pulumi.decodeOptionalInput(map['ivschat'], pulumi.decodeString),
      kafka: pulumi.decodeOptionalInput(map['kafka'], pulumi.decodeString),
      kafkaconnect: pulumi.decodeOptionalInput(
        map['kafkaconnect'],
        pulumi.decodeString,
      ),
      kendra: pulumi.decodeOptionalInput(map['kendra'], pulumi.decodeString),
      keyspaces: pulumi.decodeOptionalInput(
        map['keyspaces'],
        pulumi.decodeString,
      ),
      kinesis: pulumi.decodeOptionalInput(map['kinesis'], pulumi.decodeString),
      kinesisanalytics: pulumi.decodeOptionalInput(
        map['kinesisanalytics'],
        pulumi.decodeString,
      ),
      kinesisanalyticsv2: pulumi.decodeOptionalInput(
        map['kinesisanalyticsv2'],
        pulumi.decodeString,
      ),
      kinesisvideo: pulumi.decodeOptionalInput(
        map['kinesisvideo'],
        pulumi.decodeString,
      ),
      kms: pulumi.decodeOptionalInput(map['kms'], pulumi.decodeString),
      lakeformation: pulumi.decodeOptionalInput(
        map['lakeformation'],
        pulumi.decodeString,
      ),
      lambda: pulumi.decodeOptionalInput(map['lambda'], pulumi.decodeString),
      lambdacore: pulumi.decodeOptionalInput(
        map['lambdacore'],
        pulumi.decodeString,
      ),
      lambdamicrovms: pulumi.decodeOptionalInput(
        map['lambdamicrovms'],
        pulumi.decodeString,
      ),
      lambdaweb: pulumi.decodeOptionalInput(
        map['lambdaweb'],
        pulumi.decodeString,
      ),
      launchwizard: pulumi.decodeOptionalInput(
        map['launchwizard'],
        pulumi.decodeString,
      ),
      lex: pulumi.decodeOptionalInput(map['lex'], pulumi.decodeString),
      lexmodelbuilding: pulumi.decodeOptionalInput(
        map['lexmodelbuilding'],
        pulumi.decodeString,
      ),
      lexmodelbuildingservice: pulumi.decodeOptionalInput(
        map['lexmodelbuildingservice'],
        pulumi.decodeString,
      ),
      lexmodels: pulumi.decodeOptionalInput(
        map['lexmodels'],
        pulumi.decodeString,
      ),
      lexmodelsv2: pulumi.decodeOptionalInput(
        map['lexmodelsv2'],
        pulumi.decodeString,
      ),
      lexv2models: pulumi.decodeOptionalInput(
        map['lexv2models'],
        pulumi.decodeString,
      ),
      licensemanager: pulumi.decodeOptionalInput(
        map['licensemanager'],
        pulumi.decodeString,
      ),
      lightsail: pulumi.decodeOptionalInput(
        map['lightsail'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locationservice: pulumi.decodeOptionalInput(
        map['locationservice'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalInput(map['logs'], pulumi.decodeString),
      m2: pulumi.decodeOptionalInput(map['m2'], pulumi.decodeString),
      macie2: pulumi.decodeOptionalInput(map['macie2'], pulumi.decodeString),
      mailmanager: pulumi.decodeOptionalInput(
        map['mailmanager'],
        pulumi.decodeString,
      ),
      managedgrafana: pulumi.decodeOptionalInput(
        map['managedgrafana'],
        pulumi.decodeString,
      ),
      mediaconnect: pulumi.decodeOptionalInput(
        map['mediaconnect'],
        pulumi.decodeString,
      ),
      mediaconvert: pulumi.decodeOptionalInput(
        map['mediaconvert'],
        pulumi.decodeString,
      ),
      medialive: pulumi.decodeOptionalInput(
        map['medialive'],
        pulumi.decodeString,
      ),
      mediapackage: pulumi.decodeOptionalInput(
        map['mediapackage'],
        pulumi.decodeString,
      ),
      mediapackagev2: pulumi.decodeOptionalInput(
        map['mediapackagev2'],
        pulumi.decodeString,
      ),
      mediapackagevod: pulumi.decodeOptionalInput(
        map['mediapackagevod'],
        pulumi.decodeString,
      ),
      mediastore: pulumi.decodeOptionalInput(
        map['mediastore'],
        pulumi.decodeString,
      ),
      memorydb: pulumi.decodeOptionalInput(
        map['memorydb'],
        pulumi.decodeString,
      ),
      mgn: pulumi.decodeOptionalInput(map['mgn'], pulumi.decodeString),
      mpa: pulumi.decodeOptionalInput(map['mpa'], pulumi.decodeString),
      mq: pulumi.decodeOptionalInput(map['mq'], pulumi.decodeString),
      msk: pulumi.decodeOptionalInput(map['msk'], pulumi.decodeString),
      mwaa: pulumi.decodeOptionalInput(map['mwaa'], pulumi.decodeString),
      mwaaserverless: pulumi.decodeOptionalInput(
        map['mwaaserverless'],
        pulumi.decodeString,
      ),
      neptune: pulumi.decodeOptionalInput(map['neptune'], pulumi.decodeString),
      neptunegraph: pulumi.decodeOptionalInput(
        map['neptunegraph'],
        pulumi.decodeString,
      ),
      networkfirewall: pulumi.decodeOptionalInput(
        map['networkfirewall'],
        pulumi.decodeString,
      ),
      networkflowmonitor: pulumi.decodeOptionalInput(
        map['networkflowmonitor'],
        pulumi.decodeString,
      ),
      networkmanager: pulumi.decodeOptionalInput(
        map['networkmanager'],
        pulumi.decodeString,
      ),
      networkmonitor: pulumi.decodeOptionalInput(
        map['networkmonitor'],
        pulumi.decodeString,
      ),
      networksecuritymanager: pulumi.decodeOptionalInput(
        map['networksecuritymanager'],
        pulumi.decodeString,
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        pulumi.decodeString,
      ),
      notificationscontacts: pulumi.decodeOptionalInput(
        map['notificationscontacts'],
        pulumi.decodeString,
      ),
      oam: pulumi.decodeOptionalInput(map['oam'], pulumi.decodeString),
      observabilityadmin: pulumi.decodeOptionalInput(
        map['observabilityadmin'],
        pulumi.decodeString,
      ),
      odb: pulumi.decodeOptionalInput(map['odb'], pulumi.decodeString),
      opensearch: pulumi.decodeOptionalInput(
        map['opensearch'],
        pulumi.decodeString,
      ),
      opensearchingestion: pulumi.decodeOptionalInput(
        map['opensearchingestion'],
        pulumi.decodeString,
      ),
      opensearchserverless: pulumi.decodeOptionalInput(
        map['opensearchserverless'],
        pulumi.decodeString,
      ),
      opensearchservice: pulumi.decodeOptionalInput(
        map['opensearchservice'],
        pulumi.decodeString,
      ),
      organizations: pulumi.decodeOptionalInput(
        map['organizations'],
        pulumi.decodeString,
      ),
      osis: pulumi.decodeOptionalInput(map['osis'], pulumi.decodeString),
      outposts: pulumi.decodeOptionalInput(
        map['outposts'],
        pulumi.decodeString,
      ),
      paymentcryptography: pulumi.decodeOptionalInput(
        map['paymentcryptography'],
        pulumi.decodeString,
      ),
      pcaconnectorad: pulumi.decodeOptionalInput(
        map['pcaconnectorad'],
        pulumi.decodeString,
      ),
      pcs: pulumi.decodeOptionalInput(map['pcs'], pulumi.decodeString),
      pinpoint: pulumi.decodeOptionalInput(
        map['pinpoint'],
        pulumi.decodeString,
      ),
      pinpointsmsvoicev2: pulumi.decodeOptionalInput(
        map['pinpointsmsvoicev2'],
        pulumi.decodeString,
      ),
      pipes: pulumi.decodeOptionalInput(map['pipes'], pulumi.decodeString),
      polly: pulumi.decodeOptionalInput(map['polly'], pulumi.decodeString),
      pricing: pulumi.decodeOptionalInput(map['pricing'], pulumi.decodeString),
      pricingplanmanager: pulumi.decodeOptionalInput(
        map['pricingplanmanager'],
        pulumi.decodeString,
      ),
      prometheus: pulumi.decodeOptionalInput(
        map['prometheus'],
        pulumi.decodeString,
      ),
      prometheusservice: pulumi.decodeOptionalInput(
        map['prometheusservice'],
        pulumi.decodeString,
      ),
      qbusiness: pulumi.decodeOptionalInput(
        map['qbusiness'],
        pulumi.decodeString,
      ),
      qldb: pulumi.decodeOptionalInput(map['qldb'], pulumi.decodeString),
      quicksight: pulumi.decodeOptionalInput(
        map['quicksight'],
        pulumi.decodeString,
      ),
      ram: pulumi.decodeOptionalInput(map['ram'], pulumi.decodeString),
      rbin: pulumi.decodeOptionalInput(map['rbin'], pulumi.decodeString),
      rds: pulumi.decodeOptionalInput(map['rds'], pulumi.decodeString),
      rdsdata: pulumi.decodeOptionalInput(map['rdsdata'], pulumi.decodeString),
      rdsdataservice: pulumi.decodeOptionalInput(
        map['rdsdataservice'],
        pulumi.decodeString,
      ),
      recyclebin: pulumi.decodeOptionalInput(
        map['recyclebin'],
        pulumi.decodeString,
      ),
      redshift: pulumi.decodeOptionalInput(
        map['redshift'],
        pulumi.decodeString,
      ),
      redshiftdata: pulumi.decodeOptionalInput(
        map['redshiftdata'],
        pulumi.decodeString,
      ),
      redshiftdataapiservice: pulumi.decodeOptionalInput(
        map['redshiftdataapiservice'],
        pulumi.decodeString,
      ),
      redshiftserverless: pulumi.decodeOptionalInput(
        map['redshiftserverless'],
        pulumi.decodeString,
      ),
      rekognition: pulumi.decodeOptionalInput(
        map['rekognition'],
        pulumi.decodeString,
      ),
      resiliencehub: pulumi.decodeOptionalInput(
        map['resiliencehub'],
        pulumi.decodeString,
      ),
      resiliencehubv2: pulumi.decodeOptionalInput(
        map['resiliencehubv2'],
        pulumi.decodeString,
      ),
      resourceexplorer2: pulumi.decodeOptionalInput(
        map['resourceexplorer2'],
        pulumi.decodeString,
      ),
      resourcegroups: pulumi.decodeOptionalInput(
        map['resourcegroups'],
        pulumi.decodeString,
      ),
      resourcegroupstagging: pulumi.decodeOptionalInput(
        map['resourcegroupstagging'],
        pulumi.decodeString,
      ),
      resourcegroupstaggingapi: pulumi.decodeOptionalInput(
        map['resourcegroupstaggingapi'],
        pulumi.decodeString,
      ),
      rolesanywhere: pulumi.decodeOptionalInput(
        map['rolesanywhere'],
        pulumi.decodeString,
      ),
      route53: pulumi.decodeOptionalInput(map['route53'], pulumi.decodeString),
      route53domains: pulumi.decodeOptionalInput(
        map['route53domains'],
        pulumi.decodeString,
      ),
      route53profiles: pulumi.decodeOptionalInput(
        map['route53profiles'],
        pulumi.decodeString,
      ),
      route53recoverycontrolconfig: pulumi.decodeOptionalInput(
        map['route53recoverycontrolconfig'],
        pulumi.decodeString,
      ),
      route53recoveryreadiness: pulumi.decodeOptionalInput(
        map['route53recoveryreadiness'],
        pulumi.decodeString,
      ),
      route53resolver: pulumi.decodeOptionalInput(
        map['route53resolver'],
        pulumi.decodeString,
      ),
      rum: pulumi.decodeOptionalInput(map['rum'], pulumi.decodeString),
      s3: pulumi.decodeOptionalInput(map['s3'], pulumi.decodeString),
      s3api: pulumi.decodeOptionalInput(map['s3api'], pulumi.decodeString),
      s3control: pulumi.decodeOptionalInput(
        map['s3control'],
        pulumi.decodeString,
      ),
      s3files: pulumi.decodeOptionalInput(map['s3files'], pulumi.decodeString),
      s3outposts: pulumi.decodeOptionalInput(
        map['s3outposts'],
        pulumi.decodeString,
      ),
      s3tables: pulumi.decodeOptionalInput(
        map['s3tables'],
        pulumi.decodeString,
      ),
      s3vectors: pulumi.decodeOptionalInput(
        map['s3vectors'],
        pulumi.decodeString,
      ),
      sagemaker: pulumi.decodeOptionalInput(
        map['sagemaker'],
        pulumi.decodeString,
      ),
      savingsplans: pulumi.decodeOptionalInput(
        map['savingsplans'],
        pulumi.decodeString,
      ),
      scheduler: pulumi.decodeOptionalInput(
        map['scheduler'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeOptionalInput(map['schemas'], pulumi.decodeString),
      secretsmanager: pulumi.decodeOptionalInput(
        map['secretsmanager'],
        pulumi.decodeString,
      ),
      securityhub: pulumi.decodeOptionalInput(
        map['securityhub'],
        pulumi.decodeString,
      ),
      securityir: pulumi.decodeOptionalInput(
        map['securityir'],
        pulumi.decodeString,
      ),
      securitylake: pulumi.decodeOptionalInput(
        map['securitylake'],
        pulumi.decodeString,
      ),
      serverlessapplicationrepository: pulumi.decodeOptionalInput(
        map['serverlessapplicationrepository'],
        pulumi.decodeString,
      ),
      serverlessapprepo: pulumi.decodeOptionalInput(
        map['serverlessapprepo'],
        pulumi.decodeString,
      ),
      serverlessrepo: pulumi.decodeOptionalInput(
        map['serverlessrepo'],
        pulumi.decodeString,
      ),
      servicecatalog: pulumi.decodeOptionalInput(
        map['servicecatalog'],
        pulumi.decodeString,
      ),
      servicecatalogappregistry: pulumi.decodeOptionalInput(
        map['servicecatalogappregistry'],
        pulumi.decodeString,
      ),
      servicediscovery: pulumi.decodeOptionalInput(
        map['servicediscovery'],
        pulumi.decodeString,
      ),
      servicequotas: pulumi.decodeOptionalInput(
        map['servicequotas'],
        pulumi.decodeString,
      ),
      ses: pulumi.decodeOptionalInput(map['ses'], pulumi.decodeString),
      sesv2: pulumi.decodeOptionalInput(map['sesv2'], pulumi.decodeString),
      sfn: pulumi.decodeOptionalInput(map['sfn'], pulumi.decodeString),
      shield: pulumi.decodeOptionalInput(map['shield'], pulumi.decodeString),
      signer: pulumi.decodeOptionalInput(map['signer'], pulumi.decodeString),
      sns: pulumi.decodeOptionalInput(map['sns'], pulumi.decodeString),
      sqs: pulumi.decodeOptionalInput(map['sqs'], pulumi.decodeString),
      ssm: pulumi.decodeOptionalInput(map['ssm'], pulumi.decodeString),
      ssmcontacts: pulumi.decodeOptionalInput(
        map['ssmcontacts'],
        pulumi.decodeString,
      ),
      ssmincidents: pulumi.decodeOptionalInput(
        map['ssmincidents'],
        pulumi.decodeString,
      ),
      ssmquicksetup: pulumi.decodeOptionalInput(
        map['ssmquicksetup'],
        pulumi.decodeString,
      ),
      ssmsap: pulumi.decodeOptionalInput(map['ssmsap'], pulumi.decodeString),
      sso: pulumi.decodeOptionalInput(map['sso'], pulumi.decodeString),
      ssoadmin: pulumi.decodeOptionalInput(
        map['ssoadmin'],
        pulumi.decodeString,
      ),
      stepfunctions: pulumi.decodeOptionalInput(
        map['stepfunctions'],
        pulumi.decodeString,
      ),
      storagegateway: pulumi.decodeOptionalInput(
        map['storagegateway'],
        pulumi.decodeString,
      ),
      sts: pulumi.decodeOptionalInput(map['sts'], pulumi.decodeString),
      swf: pulumi.decodeOptionalInput(map['swf'], pulumi.decodeString),
      synthetics: pulumi.decodeOptionalInput(
        map['synthetics'],
        pulumi.decodeString,
      ),
      taxsettings: pulumi.decodeOptionalInput(
        map['taxsettings'],
        pulumi.decodeString,
      ),
      timestreaminfluxdb: pulumi.decodeOptionalInput(
        map['timestreaminfluxdb'],
        pulumi.decodeString,
      ),
      timestreamquery: pulumi.decodeOptionalInput(
        map['timestreamquery'],
        pulumi.decodeString,
      ),
      timestreamwrite: pulumi.decodeOptionalInput(
        map['timestreamwrite'],
        pulumi.decodeString,
      ),
      transcribe: pulumi.decodeOptionalInput(
        map['transcribe'],
        pulumi.decodeString,
      ),
      transcribeservice: pulumi.decodeOptionalInput(
        map['transcribeservice'],
        pulumi.decodeString,
      ),
      transfer: pulumi.decodeOptionalInput(
        map['transfer'],
        pulumi.decodeString,
      ),
      uxc: pulumi.decodeOptionalInput(map['uxc'], pulumi.decodeString),
      verifiedpermissions: pulumi.decodeOptionalInput(
        map['verifiedpermissions'],
        pulumi.decodeString,
      ),
      vpclattice: pulumi.decodeOptionalInput(
        map['vpclattice'],
        pulumi.decodeString,
      ),
      waf: pulumi.decodeOptionalInput(map['waf'], pulumi.decodeString),
      wafregional: pulumi.decodeOptionalInput(
        map['wafregional'],
        pulumi.decodeString,
      ),
      wafv2: pulumi.decodeOptionalInput(map['wafv2'], pulumi.decodeString),
      wellarchitected: pulumi.decodeOptionalInput(
        map['wellarchitected'],
        pulumi.decodeString,
      ),
      workmail: pulumi.decodeOptionalInput(
        map['workmail'],
        pulumi.decodeString,
      ),
      workspaces: pulumi.decodeOptionalInput(
        map['workspaces'],
        pulumi.decodeString,
      ),
      workspacesweb: pulumi.decodeOptionalInput(
        map['workspacesweb'],
        pulumi.decodeString,
      ),
      xray: pulumi.decodeOptionalInput(map['xray'], pulumi.decodeString),
    );
  }
}
