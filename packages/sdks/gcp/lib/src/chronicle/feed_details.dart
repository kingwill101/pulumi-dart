// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_amazon_s3_settings.dart';
import 'feed_details_amazon_s3_v2_settings.dart';
import 'feed_details_amazon_sqs_settings.dart';
import 'feed_details_amazon_sqs_v2_settings.dart';
import 'feed_details_anomali_settings.dart';
import 'feed_details_aws_ec2_hosts_settings.dart';
import 'feed_details_aws_ec2_instances_settings.dart';
import 'feed_details_aws_ec2_vpcs_settings.dart';
import 'feed_details_aws_iam_settings.dart';
import 'feed_details_azure_ad_audit_settings.dart';
import 'feed_details_azure_ad_context_settings.dart';
import 'feed_details_azure_ad_settings.dart';
import 'feed_details_azure_blob_store_settings.dart';
import 'feed_details_azure_blob_store_v2_settings.dart';
import 'feed_details_azure_event_hub_settings.dart';
import 'feed_details_azure_mdm_intune_settings.dart';
import 'feed_details_cloud_passage_settings.dart';
import 'feed_details_cortex_xdr_settings.dart';
import 'feed_details_crowdstrike_alerts_settings.dart';
import 'feed_details_crowdstrike_detects_settings.dart';
import 'feed_details_dummy_log_type_settings.dart';
import 'feed_details_duo_auth_settings.dart';
import 'feed_details_duo_user_context_settings.dart';
import 'feed_details_fox_it_stix_settings.dart';
import 'feed_details_gcs_settings.dart';
import 'feed_details_gcs_v2_settings.dart';
import 'feed_details_google_cloud_identity_device_users_settings.dart';
import 'feed_details_google_cloud_identity_devices_settings.dart';
import 'feed_details_google_cloud_storage_event_driven_settings.dart';
import 'feed_details_http_settings.dart';
import 'feed_details_https_push_amazon_kinesis_firehose_settings.dart';
import 'feed_details_https_push_google_cloud_pubsub_settings.dart';
import 'feed_details_https_push_webhook_settings.dart';
import 'feed_details_imperva_waf_settings.dart';
import 'feed_details_mandiant_ioc_settings.dart';
import 'feed_details_microsoft_graph_alert_settings.dart';
import 'feed_details_microsoft_security_center_alert_settings.dart';
import 'feed_details_mimecast_mail_settings.dart';
import 'feed_details_mimecast_mail_v2_settings.dart';
import 'feed_details_netskope_alert_settings.dart';
import 'feed_details_netskope_alert_v2_settings.dart';
import 'feed_details_office365_settings.dart';
import 'feed_details_okta_settings.dart';
import 'feed_details_okta_user_context_settings.dart';
import 'feed_details_pan_ioc_settings.dart';
import 'feed_details_pan_prisma_cloud_settings.dart';
import 'feed_details_proofpoint_mail_settings.dart';
import 'feed_details_proofpoint_on_demand_settings.dart';
import 'feed_details_pubsub_settings.dart';
import 'feed_details_qualys_scan_settings.dart';
import 'feed_details_qualys_vm_settings.dart';
import 'feed_details_rapid7_insight_settings.dart';
import 'feed_details_recorded_future_ioc_settings.dart';
import 'feed_details_rh_isac_ioc_settings.dart';
import 'feed_details_salesforce_settings.dart';
import 'feed_details_sentinelone_alert_settings.dart';
import 'feed_details_service_now_cmdb_settings.dart';
import 'feed_details_sftp_settings.dart';
import 'feed_details_symantec_event_export_settings.dart';
import 'feed_details_thinkst_canary_settings.dart';
import 'feed_details_threat_connect_ioc_settings.dart';
import 'feed_details_threat_connect_ioc_v3_settings.dart';
import 'feed_details_trellix_hx_alerts_settings.dart';
import 'feed_details_trellix_hx_bulk_acqs_settings.dart';
import 'feed_details_trellix_hx_hosts_settings.dart';
import 'feed_details_workday_settings.dart';
import 'feed_details_workspace_activity_settings.dart';
import 'feed_details_workspace_alerts_settings.dart';
import 'feed_details_workspace_chrome_os_settings.dart';
import 'feed_details_workspace_groups_settings.dart';
import 'feed_details_workspace_mobile_settings.dart';
import 'feed_details_workspace_privileges_settings.dart';
import 'feed_details_workspace_users_settings.dart';

class const FeedDetails({
  /// Settings required by Amazon Kinesis Firehose Feeds(HTTP-Push).
  final pulumi.Input<Map<String, dynamic>?>? amazonKinesisFirehoseSettings,

  /// Amazon S3 settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAmazonS3Settings?>? amazonS3Settings,

  /// AmazonS3V2Settings is the settings proto for Omniflow S3 feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAmazonS3V2Settings?>? amazonS3V2Settings,

  /// Amazon SQS settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAmazonSqsSettings?>? amazonSqsSettings,

  /// AmazonSQSV2Settings is the settings proto for Omniflow SQS feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAmazonSqsV2Settings?>? amazonSqsV2Settings,

  /// Anomali IOC settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAnomaliSettings?>? anomaliSettings,

  /// The asset namespace to apply to all logs ingested through this feed.
  final pulumi.Input<String?>? assetNamespace,

  /// AWS EC2 Hosts Settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAwsEc2HostsSettings?>? awsEc2HostsSettings,

  /// AWS EC2 Instances Settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAwsEc2InstancesSettings?>?
  awsEc2InstancesSettings,

  /// AWS EC2 Vpcs Settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAwsEc2VpcsSettings?>? awsEc2VpcsSettings,

  /// AWSIAMSettings contains details needed for creating an AWS IAM feed.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAwsIamSettings?>? awsIamSettings,

  /// Azure AD Audit settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureAdAuditSettings?>? azureAdAuditSettings,

  /// Azure AD Context settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureAdContextSettings?>?
  azureAdContextSettings,

  /// Azure AD settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureAdSettings?>? azureAdSettings,

  /// Azure Blob Storage settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureBlobStoreSettings?>?
  azureBlobStoreSettings,

  /// AzureBlobStoreV2Settings is the settings proto for Azure Blob Storage feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureBlobStoreV2Settings?>?
  azureBlobStoreV2Settings,

  /// Settings required by Azure Event Hub Feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureEventHubSettings?>? azureEventHubSettings,

  /// Azure MDM Intune settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureMdmIntuneSettings?>?
  azureMdmIntuneSettings,

  /// CloudPassage settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCloudPassageSettings?>? cloudPassageSettings,

  /// PAN Cortex XDR settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCortexXdrSettings?>? cortexXdrSettings,

  /// CrowdStrike Alerts settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCrowdstrikeAlertsSettings?>?
  crowdstrikeAlertsSettings,

  /// CrowdStrike Detects settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCrowdstrikeDetectsSettings?>?
  crowdstrikeDetectsSettings,

  /// Settings required by Feeds of DummyLogType(used for testing purposes).
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsDummyLogTypeSettings?>? dummyLogTypeSettings,

  /// Duo Authentication settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsDuoAuthSettings?>? duoAuthSettings,

  /// Duo User Context settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsDuoUserContextSettings?>?
  duoUserContextSettings,

  /// Source Type of the feed.
  /// Possible values:
  /// GOOGLE_CLOUD_STORAGE
  /// HTTP
  /// SFTP
  /// AMAZON_S3
  /// AZURE_BLOBSTORE
  /// API
  /// AMAZON_SQS
  /// PUBSUB
  /// AMAZON_KINESIS_FIREHOSE
  /// WEBHOOK
  /// HTTPS_PUSH_GOOGLE_CLOUD_PUBSUB
  /// HTTPS_PUSH_AMAZON_KINESIS_FIREHOSE
  /// HTTPS_PUSH_WEBHOOK
  /// AZURE_EVENT_HUB
  /// GOOGLE_CLOUD_STORAGE_V2
  /// AMAZON_S3_V2
  /// AMAZON_SQS_V2
  /// AZURE_BLOBSTORE_V2
  /// GOOGLE_CLOUD_STORAGE_EVENT_DRIVEN
  /// Possible values are: `GOOGLE_CLOUD_STORAGE`, `HTTP`, `SFTP`, `AMAZON_S3`, `AZURE_BLOBSTORE`, `API`, `AMAZON_SQS`, `PUBSUB`, `AMAZON_KINESIS_FIREHOSE`, `WEBHOOK`, `HTTPS_PUSH_GOOGLE_CLOUD_PUBSUB`, `HTTPS_PUSH_AMAZON_KINESIS_FIREHOSE`, `HTTPS_PUSH_WEBHOOK`, `AZURE_EVENT_HUB`, `GOOGLE_CLOUD_STORAGE_V2`, `AMAZON_S3_V2`, `AMAZON_SQS_V2`, `AZURE_BLOBSTORE_V2`, `GOOGLE_CLOUD_STORAGE_EVENT_DRIVEN`.
  final pulumi.Input<String?>? feedSourceType,

  /// Fox-IT STIX settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsFoxItStixSettings?>? foxItStixSettings,

  /// Google Cloud Storage settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsGcsSettings?>? gcsSettings,

  /// GoogleCloudStorageV2Settings is the settings proto for Omniflow Google Cloud
  /// Storage feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsGcsV2Settings?>? gcsV2Settings,

  /// Google Cloud Identity Device Users settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsGoogleCloudIdentityDeviceUsersSettings?>?
  googleCloudIdentityDeviceUsersSettings,

  /// Google Cloud Identity Devices settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsGoogleCloudIdentityDevicesSettings?>?
  googleCloudIdentityDevicesSettings,

  /// GoogleCloudStorageEventDrivenSettings is the settings proto for Omniflow
  /// Google Cloud Storage feeds driven by pubsub events.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsGoogleCloudStorageEventDrivenSettings?>?
  googleCloudStorageEventDrivenSettings,

  /// HTTP settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsHttpSettings?>? httpSettings,

  /// Settings required by Amazon Kinesis Firehose Feeds(HTTPS-Push V2).
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsHttpsPushAmazonKinesisFirehoseSettings?>?
  httpsPushAmazonKinesisFirehoseSettings,

  /// Settings required by Google Cloud Platform Pub/Sub Feeds(HTTPS-Push V2).
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsHttpsPushGoogleCloudPubsubSettings?>?
  httpsPushGoogleCloudPubsubSettings,

  /// Settings required by Webhook Feeds(HTTPS-Push V2).
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsHttpsPushWebhookSettings?>?
  httpsPushWebhookSettings,

  /// Imperva WAF settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsImpervaWafSettings?>? impervaWafSettings,

  /// The ingestion metadata labels to apply to all logs ingested through this
  /// feed, and the resulting normalized data.
  final pulumi.Input<Map<String, String>?>? labels,

  /// LogType.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/logTypes/{log_type}
  required final pulumi.Input<String> logType,

  /// Mandiant IOC settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMandiantIocSettings?>? mandiantIocSettings,

  /// Microsoft Graph Alert settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMicrosoftGraphAlertSettings?>?
  microsoftGraphAlertSettings,

  /// Microsoft Security Center alert settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMicrosoftSecurityCenterAlertSettings?>?
  microsoftSecurityCenterAlertSettings,

  /// Mimecast Mail settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMimecastMailSettings?>? mimecastMailSettings,

  /// Mimecast Mail V2 Settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMimecastMailV2Settings?>?
  mimecastMailV2Settings,

  /// Netskope Alert settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsNetskopeAlertSettings?>? netskopeAlertSettings,

  /// Netskope Alert V2 settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsNetskopeAlertV2Settings?>?
  netskopeAlertV2Settings,

  /// Office 365 settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsOffice365Settings?>? office365Settings,

  /// Okta settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsOktaSettings?>? oktaSettings,

  /// Okta user context settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsOktaUserContextSettings?>?
  oktaUserContextSettings,

  /// PAN IOC settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsPanIocSettings?>? panIocSettings,

  /// PAN Prisma Cloud settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsPanPrismaCloudSettings?>?
  panPrismaCloudSettings,

  /// Proofpoint Mail settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsProofpointMailSettings?>?
  proofpointMailSettings,

  /// Proofpoint On-demand settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsProofpointOnDemandSettings?>?
  proofpointOnDemandSettings,

  /// Settings required by Google Cloud Pub/Sub Feeds(HTTP-Push).
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsPubsubSettings?>? pubsubSettings,

  /// Qualys Scan settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsQualysScanSettings?>? qualysScanSettings,

  /// Qualys VM settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsQualysVmSettings?>? qualysVmSettings,

  /// Rapid7 Insight settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsRapid7InsightSettings?>? rapid7InsightSettings,

  /// Recorded Future IOC settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsRecordedFutureIocSettings?>?
  recordedFutureIocSettings,

  /// RH-ISAC settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsRhIsacIocSettings?>? rhIsacIocSettings,

  /// Salesforce settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSalesforceSettings?>? salesforceSettings,

  /// SentinelOne Alert settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSentineloneAlertSettings?>?
  sentineloneAlertSettings,

  /// ServiceNow CMDB settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsServiceNowCmdbSettings?>?
  serviceNowCmdbSettings,

  /// SFTP settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSftpSettings?>? sftpSettings,

  /// (Output)
  /// The status of the feed's migration to STS.
  /// Possible values:
  /// NOT_READY
  /// READY
  /// AUTH_RECONFIG_REQUIRED
  final pulumi.Input<String?>? stsMigrationReadiness,

  /// Symantec Event Export settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSymantecEventExportSettings?>?
  symantecEventExportSettings,

  /// Thinkst Canary settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsThinkstCanarySettings?>? thinkstCanarySettings,

  /// ThreatConnect IOC Settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsThreatConnectIocSettings?>?
  threatConnectIocSettings,

  /// ThreatConnectIoCV3Settings
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsThreatConnectIocV3Settings?>?
  threatConnectIocV3Settings,

  /// Settings required by Feeds of TrellixHxAlerts.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxAlertsSettings?>?
  trellixHxAlertsSettings,

  /// Settings required by Feeds of TrellixHxBulkAcqs.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxBulkAcqsSettings?>?
  trellixHxBulkAcqsSettings,

  /// Settings required by Feeds of TrellixHxHosts.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxHostsSettings?>?
  trellixHxHostsSettings,

  /// Settings required by Webhook Feeds(HTTP-Push).
  final pulumi.Input<Map<String, dynamic>?>? webhookSettings,

  /// Workday settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkdaySettings?>? workdaySettings,

  /// Workspace Activity settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceActivitySettings?>?
  workspaceActivitySettings,

  /// Workspace Alert settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceAlertsSettings?>?
  workspaceAlertsSettings,

  /// Workspace Chrome OS settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceChromeOsSettings?>?
  workspaceChromeOsSettings,

  /// Workspace Groups settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceGroupsSettings?>?
  workspaceGroupsSettings,

  /// Workspace Mobile settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceMobileSettings?>?
  workspaceMobileSettings,

  /// Workspace Privileges settings.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspacePrivilegesSettings?>?
  workspacePrivilegesSettings,

  /// Workspace Users settings.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedDetailsAmazonS3Settings"&gt;&lt;/a&gt;The `amazonS3Settings` block supports:
  final pulumi.Input<FeedDetailsWorkspaceUsersSettings?>?
  workspaceUsersSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonKinesisFirehoseSettings': ?amazonKinesisFirehoseSettings,
      'amazonS3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAmazonS3Settings,
            Map<String, dynamic>
          >(amazonS3Settings, (value) => value.toMap()),
      'amazonS3V2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAmazonS3V2Settings,
            Map<String, dynamic>
          >(amazonS3V2Settings, (value) => value.toMap()),
      'amazonSqsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAmazonSqsSettings,
            Map<String, dynamic>
          >(amazonSqsSettings, (value) => value.toMap()),
      'amazonSqsV2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAmazonSqsV2Settings,
            Map<String, dynamic>
          >(amazonSqsV2Settings, (value) => value.toMap()),
      'anomaliSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAnomaliSettings,
            Map<String, dynamic>
          >(anomaliSettings, (value) => value.toMap()),
      'assetNamespace': ?assetNamespace,
      'awsEc2HostsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsEc2HostsSettings,
            Map<String, dynamic>
          >(awsEc2HostsSettings, (value) => value.toMap()),
      'awsEc2InstancesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsEc2InstancesSettings,
            Map<String, dynamic>
          >(awsEc2InstancesSettings, (value) => value.toMap()),
      'awsEc2VpcsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsEc2VpcsSettings,
            Map<String, dynamic>
          >(awsEc2VpcsSettings, (value) => value.toMap()),
      'awsIamSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsIamSettings,
            Map<String, dynamic>
          >(awsIamSettings, (value) => value.toMap()),
      'azureAdAuditSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureAdAuditSettings,
            Map<String, dynamic>
          >(azureAdAuditSettings, (value) => value.toMap()),
      'azureAdContextSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureAdContextSettings,
            Map<String, dynamic>
          >(azureAdContextSettings, (value) => value.toMap()),
      'azureAdSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureAdSettings,
            Map<String, dynamic>
          >(azureAdSettings, (value) => value.toMap()),
      'azureBlobStoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureBlobStoreSettings,
            Map<String, dynamic>
          >(azureBlobStoreSettings, (value) => value.toMap()),
      'azureBlobStoreV2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureBlobStoreV2Settings,
            Map<String, dynamic>
          >(azureBlobStoreV2Settings, (value) => value.toMap()),
      'azureEventHubSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureEventHubSettings,
            Map<String, dynamic>
          >(azureEventHubSettings, (value) => value.toMap()),
      'azureMdmIntuneSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureMdmIntuneSettings,
            Map<String, dynamic>
          >(azureMdmIntuneSettings, (value) => value.toMap()),
      'cloudPassageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCloudPassageSettings,
            Map<String, dynamic>
          >(cloudPassageSettings, (value) => value.toMap()),
      'cortexXdrSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCortexXdrSettings,
            Map<String, dynamic>
          >(cortexXdrSettings, (value) => value.toMap()),
      'crowdstrikeAlertsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCrowdstrikeAlertsSettings,
            Map<String, dynamic>
          >(crowdstrikeAlertsSettings, (value) => value.toMap()),
      'crowdstrikeDetectsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCrowdstrikeDetectsSettings,
            Map<String, dynamic>
          >(crowdstrikeDetectsSettings, (value) => value.toMap()),
      'dummyLogTypeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsDummyLogTypeSettings,
            Map<String, dynamic>
          >(dummyLogTypeSettings, (value) => value.toMap()),
      'duoAuthSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsDuoAuthSettings,
            Map<String, dynamic>
          >(duoAuthSettings, (value) => value.toMap()),
      'duoUserContextSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsDuoUserContextSettings,
            Map<String, dynamic>
          >(duoUserContextSettings, (value) => value.toMap()),
      'feedSourceType': ?feedSourceType,
      'foxItStixSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsFoxItStixSettings,
            Map<String, dynamic>
          >(foxItStixSettings, (value) => value.toMap()),
      'gcsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGcsSettings,
            Map<String, dynamic>
          >(gcsSettings, (value) => value.toMap()),
      'gcsV2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGcsV2Settings,
            Map<String, dynamic>
          >(gcsV2Settings, (value) => value.toMap()),
      'googleCloudIdentityDeviceUsersSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDeviceUsersSettings,
            Map<String, dynamic>
          >(googleCloudIdentityDeviceUsersSettings, (value) => value.toMap()),
      'googleCloudIdentityDevicesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDevicesSettings,
            Map<String, dynamic>
          >(googleCloudIdentityDevicesSettings, (value) => value.toMap()),
      'googleCloudStorageEventDrivenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudStorageEventDrivenSettings,
            Map<String, dynamic>
          >(googleCloudStorageEventDrivenSettings, (value) => value.toMap()),
      'httpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsHttpSettings,
            Map<String, dynamic>
          >(httpSettings, (value) => value.toMap()),
      'httpsPushAmazonKinesisFirehoseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsHttpsPushAmazonKinesisFirehoseSettings,
            Map<String, dynamic>
          >(httpsPushAmazonKinesisFirehoseSettings, (value) => value.toMap()),
      'httpsPushGoogleCloudPubsubSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsHttpsPushGoogleCloudPubsubSettings,
            Map<String, dynamic>
          >(httpsPushGoogleCloudPubsubSettings, (value) => value.toMap()),
      'httpsPushWebhookSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsHttpsPushWebhookSettings,
            Map<String, dynamic>
          >(httpsPushWebhookSettings, (value) => value.toMap()),
      'impervaWafSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsImpervaWafSettings,
            Map<String, dynamic>
          >(impervaWafSettings, (value) => value.toMap()),
      'labels': ?labels,
      'logType': logType,
      'mandiantIocSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMandiantIocSettings,
            Map<String, dynamic>
          >(mandiantIocSettings, (value) => value.toMap()),
      'microsoftGraphAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMicrosoftGraphAlertSettings,
            Map<String, dynamic>
          >(microsoftGraphAlertSettings, (value) => value.toMap()),
      'microsoftSecurityCenterAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMicrosoftSecurityCenterAlertSettings,
            Map<String, dynamic>
          >(microsoftSecurityCenterAlertSettings, (value) => value.toMap()),
      'mimecastMailSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMimecastMailSettings,
            Map<String, dynamic>
          >(mimecastMailSettings, (value) => value.toMap()),
      'mimecastMailV2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMimecastMailV2Settings,
            Map<String, dynamic>
          >(mimecastMailV2Settings, (value) => value.toMap()),
      'netskopeAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsNetskopeAlertSettings,
            Map<String, dynamic>
          >(netskopeAlertSettings, (value) => value.toMap()),
      'netskopeAlertV2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsNetskopeAlertV2Settings,
            Map<String, dynamic>
          >(netskopeAlertV2Settings, (value) => value.toMap()),
      'office365Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsOffice365Settings,
            Map<String, dynamic>
          >(office365Settings, (value) => value.toMap()),
      'oktaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsOktaSettings,
            Map<String, dynamic>
          >(oktaSettings, (value) => value.toMap()),
      'oktaUserContextSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsOktaUserContextSettings,
            Map<String, dynamic>
          >(oktaUserContextSettings, (value) => value.toMap()),
      'panIocSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsPanIocSettings,
            Map<String, dynamic>
          >(panIocSettings, (value) => value.toMap()),
      'panPrismaCloudSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsPanPrismaCloudSettings,
            Map<String, dynamic>
          >(panPrismaCloudSettings, (value) => value.toMap()),
      'proofpointMailSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsProofpointMailSettings,
            Map<String, dynamic>
          >(proofpointMailSettings, (value) => value.toMap()),
      'proofpointOnDemandSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsProofpointOnDemandSettings,
            Map<String, dynamic>
          >(proofpointOnDemandSettings, (value) => value.toMap()),
      'pubsubSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsPubsubSettings,
            Map<String, dynamic>
          >(pubsubSettings, (value) => value.toMap()),
      'qualysScanSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsQualysScanSettings,
            Map<String, dynamic>
          >(qualysScanSettings, (value) => value.toMap()),
      'qualysVmSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsQualysVmSettings,
            Map<String, dynamic>
          >(qualysVmSettings, (value) => value.toMap()),
      'rapid7InsightSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsRapid7InsightSettings,
            Map<String, dynamic>
          >(rapid7InsightSettings, (value) => value.toMap()),
      'recordedFutureIocSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsRecordedFutureIocSettings,
            Map<String, dynamic>
          >(recordedFutureIocSettings, (value) => value.toMap()),
      'rhIsacIocSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsRhIsacIocSettings,
            Map<String, dynamic>
          >(rhIsacIocSettings, (value) => value.toMap()),
      'salesforceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSalesforceSettings,
            Map<String, dynamic>
          >(salesforceSettings, (value) => value.toMap()),
      'sentineloneAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSentineloneAlertSettings,
            Map<String, dynamic>
          >(sentineloneAlertSettings, (value) => value.toMap()),
      'serviceNowCmdbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsServiceNowCmdbSettings,
            Map<String, dynamic>
          >(serviceNowCmdbSettings, (value) => value.toMap()),
      'sftpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSftpSettings,
            Map<String, dynamic>
          >(sftpSettings, (value) => value.toMap()),
      'stsMigrationReadiness': ?stsMigrationReadiness,
      'symantecEventExportSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSymantecEventExportSettings,
            Map<String, dynamic>
          >(symantecEventExportSettings, (value) => value.toMap()),
      'thinkstCanarySettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsThinkstCanarySettings,
            Map<String, dynamic>
          >(thinkstCanarySettings, (value) => value.toMap()),
      'threatConnectIocSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsThreatConnectIocSettings,
            Map<String, dynamic>
          >(threatConnectIocSettings, (value) => value.toMap()),
      'threatConnectIocV3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsThreatConnectIocV3Settings,
            Map<String, dynamic>
          >(threatConnectIocV3Settings, (value) => value.toMap()),
      'trellixHxAlertsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxAlertsSettings,
            Map<String, dynamic>
          >(trellixHxAlertsSettings, (value) => value.toMap()),
      'trellixHxBulkAcqsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxBulkAcqsSettings,
            Map<String, dynamic>
          >(trellixHxBulkAcqsSettings, (value) => value.toMap()),
      'trellixHxHostsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxHostsSettings,
            Map<String, dynamic>
          >(trellixHxHostsSettings, (value) => value.toMap()),
      'webhookSettings': ?webhookSettings,
      'workdaySettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkdaySettings,
            Map<String, dynamic>
          >(workdaySettings, (value) => value.toMap()),
      'workspaceActivitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceActivitySettings,
            Map<String, dynamic>
          >(workspaceActivitySettings, (value) => value.toMap()),
      'workspaceAlertsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceAlertsSettings,
            Map<String, dynamic>
          >(workspaceAlertsSettings, (value) => value.toMap()),
      'workspaceChromeOsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceChromeOsSettings,
            Map<String, dynamic>
          >(workspaceChromeOsSettings, (value) => value.toMap()),
      'workspaceGroupsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceGroupsSettings,
            Map<String, dynamic>
          >(workspaceGroupsSettings, (value) => value.toMap()),
      'workspaceMobileSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceMobileSettings,
            Map<String, dynamic>
          >(workspaceMobileSettings, (value) => value.toMap()),
      'workspacePrivilegesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspacePrivilegesSettings,
            Map<String, dynamic>
          >(workspacePrivilegesSettings, (value) => value.toMap()),
      'workspaceUsersSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceUsersSettings,
            Map<String, dynamic>
          >(workspaceUsersSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonKinesisFirehoseSettings: pulumi.decodeOptionalInput(
        map['amazonKinesisFirehoseSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      amazonS3Settings: pulumi.decodeOptionalObjectInput(
        map['amazonS3Settings'],
        FeedDetailsAmazonS3Settings.fromMap,
      ),
      amazonS3V2Settings: pulumi.decodeOptionalObjectInput(
        map['amazonS3V2Settings'],
        FeedDetailsAmazonS3V2Settings.fromMap,
      ),
      amazonSqsSettings: pulumi.decodeOptionalObjectInput(
        map['amazonSqsSettings'],
        FeedDetailsAmazonSqsSettings.fromMap,
      ),
      amazonSqsV2Settings: pulumi.decodeOptionalObjectInput(
        map['amazonSqsV2Settings'],
        FeedDetailsAmazonSqsV2Settings.fromMap,
      ),
      anomaliSettings: pulumi.decodeOptionalObjectInput(
        map['anomaliSettings'],
        FeedDetailsAnomaliSettings.fromMap,
      ),
      assetNamespace: pulumi.decodeOptionalInput(
        map['assetNamespace'],
        pulumi.decodeString,
      ),
      awsEc2HostsSettings: pulumi.decodeOptionalObjectInput(
        map['awsEc2HostsSettings'],
        FeedDetailsAwsEc2HostsSettings.fromMap,
      ),
      awsEc2InstancesSettings: pulumi.decodeOptionalObjectInput(
        map['awsEc2InstancesSettings'],
        FeedDetailsAwsEc2InstancesSettings.fromMap,
      ),
      awsEc2VpcsSettings: pulumi.decodeOptionalObjectInput(
        map['awsEc2VpcsSettings'],
        FeedDetailsAwsEc2VpcsSettings.fromMap,
      ),
      awsIamSettings: pulumi.decodeOptionalObjectInput(
        map['awsIamSettings'],
        FeedDetailsAwsIamSettings.fromMap,
      ),
      azureAdAuditSettings: pulumi.decodeOptionalObjectInput(
        map['azureAdAuditSettings'],
        FeedDetailsAzureAdAuditSettings.fromMap,
      ),
      azureAdContextSettings: pulumi.decodeOptionalObjectInput(
        map['azureAdContextSettings'],
        FeedDetailsAzureAdContextSettings.fromMap,
      ),
      azureAdSettings: pulumi.decodeOptionalObjectInput(
        map['azureAdSettings'],
        FeedDetailsAzureAdSettings.fromMap,
      ),
      azureBlobStoreSettings: pulumi.decodeOptionalObjectInput(
        map['azureBlobStoreSettings'],
        FeedDetailsAzureBlobStoreSettings.fromMap,
      ),
      azureBlobStoreV2Settings: pulumi.decodeOptionalObjectInput(
        map['azureBlobStoreV2Settings'],
        FeedDetailsAzureBlobStoreV2Settings.fromMap,
      ),
      azureEventHubSettings: pulumi.decodeOptionalObjectInput(
        map['azureEventHubSettings'],
        FeedDetailsAzureEventHubSettings.fromMap,
      ),
      azureMdmIntuneSettings: pulumi.decodeOptionalObjectInput(
        map['azureMdmIntuneSettings'],
        FeedDetailsAzureMdmIntuneSettings.fromMap,
      ),
      cloudPassageSettings: pulumi.decodeOptionalObjectInput(
        map['cloudPassageSettings'],
        FeedDetailsCloudPassageSettings.fromMap,
      ),
      cortexXdrSettings: pulumi.decodeOptionalObjectInput(
        map['cortexXdrSettings'],
        FeedDetailsCortexXdrSettings.fromMap,
      ),
      crowdstrikeAlertsSettings: pulumi.decodeOptionalObjectInput(
        map['crowdstrikeAlertsSettings'],
        FeedDetailsCrowdstrikeAlertsSettings.fromMap,
      ),
      crowdstrikeDetectsSettings: pulumi.decodeOptionalObjectInput(
        map['crowdstrikeDetectsSettings'],
        FeedDetailsCrowdstrikeDetectsSettings.fromMap,
      ),
      dummyLogTypeSettings: pulumi.decodeOptionalObjectInput(
        map['dummyLogTypeSettings'],
        FeedDetailsDummyLogTypeSettings.fromMap,
      ),
      duoAuthSettings: pulumi.decodeOptionalObjectInput(
        map['duoAuthSettings'],
        FeedDetailsDuoAuthSettings.fromMap,
      ),
      duoUserContextSettings: pulumi.decodeOptionalObjectInput(
        map['duoUserContextSettings'],
        FeedDetailsDuoUserContextSettings.fromMap,
      ),
      feedSourceType: pulumi.decodeOptionalInput(
        map['feedSourceType'],
        pulumi.decodeString,
      ),
      foxItStixSettings: pulumi.decodeOptionalObjectInput(
        map['foxItStixSettings'],
        FeedDetailsFoxItStixSettings.fromMap,
      ),
      gcsSettings: pulumi.decodeOptionalObjectInput(
        map['gcsSettings'],
        FeedDetailsGcsSettings.fromMap,
      ),
      gcsV2Settings: pulumi.decodeOptionalObjectInput(
        map['gcsV2Settings'],
        FeedDetailsGcsV2Settings.fromMap,
      ),
      googleCloudIdentityDeviceUsersSettings: pulumi.decodeOptionalObjectInput(
        map['googleCloudIdentityDeviceUsersSettings'],
        FeedDetailsGoogleCloudIdentityDeviceUsersSettings.fromMap,
      ),
      googleCloudIdentityDevicesSettings: pulumi.decodeOptionalObjectInput(
        map['googleCloudIdentityDevicesSettings'],
        FeedDetailsGoogleCloudIdentityDevicesSettings.fromMap,
      ),
      googleCloudStorageEventDrivenSettings: pulumi.decodeOptionalObjectInput(
        map['googleCloudStorageEventDrivenSettings'],
        FeedDetailsGoogleCloudStorageEventDrivenSettings.fromMap,
      ),
      httpSettings: pulumi.decodeOptionalObjectInput(
        map['httpSettings'],
        FeedDetailsHttpSettings.fromMap,
      ),
      httpsPushAmazonKinesisFirehoseSettings: pulumi.decodeOptionalObjectInput(
        map['httpsPushAmazonKinesisFirehoseSettings'],
        FeedDetailsHttpsPushAmazonKinesisFirehoseSettings.fromMap,
      ),
      httpsPushGoogleCloudPubsubSettings: pulumi.decodeOptionalObjectInput(
        map['httpsPushGoogleCloudPubsubSettings'],
        FeedDetailsHttpsPushGoogleCloudPubsubSettings.fromMap,
      ),
      httpsPushWebhookSettings: pulumi.decodeOptionalObjectInput(
        map['httpsPushWebhookSettings'],
        FeedDetailsHttpsPushWebhookSettings.fromMap,
      ),
      impervaWafSettings: pulumi.decodeOptionalObjectInput(
        map['impervaWafSettings'],
        FeedDetailsImpervaWafSettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
      mandiantIocSettings: pulumi.decodeOptionalObjectInput(
        map['mandiantIocSettings'],
        FeedDetailsMandiantIocSettings.fromMap,
      ),
      microsoftGraphAlertSettings: pulumi.decodeOptionalObjectInput(
        map['microsoftGraphAlertSettings'],
        FeedDetailsMicrosoftGraphAlertSettings.fromMap,
      ),
      microsoftSecurityCenterAlertSettings: pulumi.decodeOptionalObjectInput(
        map['microsoftSecurityCenterAlertSettings'],
        FeedDetailsMicrosoftSecurityCenterAlertSettings.fromMap,
      ),
      mimecastMailSettings: pulumi.decodeOptionalObjectInput(
        map['mimecastMailSettings'],
        FeedDetailsMimecastMailSettings.fromMap,
      ),
      mimecastMailV2Settings: pulumi.decodeOptionalObjectInput(
        map['mimecastMailV2Settings'],
        FeedDetailsMimecastMailV2Settings.fromMap,
      ),
      netskopeAlertSettings: pulumi.decodeOptionalObjectInput(
        map['netskopeAlertSettings'],
        FeedDetailsNetskopeAlertSettings.fromMap,
      ),
      netskopeAlertV2Settings: pulumi.decodeOptionalObjectInput(
        map['netskopeAlertV2Settings'],
        FeedDetailsNetskopeAlertV2Settings.fromMap,
      ),
      office365Settings: pulumi.decodeOptionalObjectInput(
        map['office365Settings'],
        FeedDetailsOffice365Settings.fromMap,
      ),
      oktaSettings: pulumi.decodeOptionalObjectInput(
        map['oktaSettings'],
        FeedDetailsOktaSettings.fromMap,
      ),
      oktaUserContextSettings: pulumi.decodeOptionalObjectInput(
        map['oktaUserContextSettings'],
        FeedDetailsOktaUserContextSettings.fromMap,
      ),
      panIocSettings: pulumi.decodeOptionalObjectInput(
        map['panIocSettings'],
        FeedDetailsPanIocSettings.fromMap,
      ),
      panPrismaCloudSettings: pulumi.decodeOptionalObjectInput(
        map['panPrismaCloudSettings'],
        FeedDetailsPanPrismaCloudSettings.fromMap,
      ),
      proofpointMailSettings: pulumi.decodeOptionalObjectInput(
        map['proofpointMailSettings'],
        FeedDetailsProofpointMailSettings.fromMap,
      ),
      proofpointOnDemandSettings: pulumi.decodeOptionalObjectInput(
        map['proofpointOnDemandSettings'],
        FeedDetailsProofpointOnDemandSettings.fromMap,
      ),
      pubsubSettings: pulumi.decodeOptionalObjectInput(
        map['pubsubSettings'],
        FeedDetailsPubsubSettings.fromMap,
      ),
      qualysScanSettings: pulumi.decodeOptionalObjectInput(
        map['qualysScanSettings'],
        FeedDetailsQualysScanSettings.fromMap,
      ),
      qualysVmSettings: pulumi.decodeOptionalObjectInput(
        map['qualysVmSettings'],
        FeedDetailsQualysVmSettings.fromMap,
      ),
      rapid7InsightSettings: pulumi.decodeOptionalObjectInput(
        map['rapid7InsightSettings'],
        FeedDetailsRapid7InsightSettings.fromMap,
      ),
      recordedFutureIocSettings: pulumi.decodeOptionalObjectInput(
        map['recordedFutureIocSettings'],
        FeedDetailsRecordedFutureIocSettings.fromMap,
      ),
      rhIsacIocSettings: pulumi.decodeOptionalObjectInput(
        map['rhIsacIocSettings'],
        FeedDetailsRhIsacIocSettings.fromMap,
      ),
      salesforceSettings: pulumi.decodeOptionalObjectInput(
        map['salesforceSettings'],
        FeedDetailsSalesforceSettings.fromMap,
      ),
      sentineloneAlertSettings: pulumi.decodeOptionalObjectInput(
        map['sentineloneAlertSettings'],
        FeedDetailsSentineloneAlertSettings.fromMap,
      ),
      serviceNowCmdbSettings: pulumi.decodeOptionalObjectInput(
        map['serviceNowCmdbSettings'],
        FeedDetailsServiceNowCmdbSettings.fromMap,
      ),
      sftpSettings: pulumi.decodeOptionalObjectInput(
        map['sftpSettings'],
        FeedDetailsSftpSettings.fromMap,
      ),
      stsMigrationReadiness: pulumi.decodeOptionalInput(
        map['stsMigrationReadiness'],
        pulumi.decodeString,
      ),
      symantecEventExportSettings: pulumi.decodeOptionalObjectInput(
        map['symantecEventExportSettings'],
        FeedDetailsSymantecEventExportSettings.fromMap,
      ),
      thinkstCanarySettings: pulumi.decodeOptionalObjectInput(
        map['thinkstCanarySettings'],
        FeedDetailsThinkstCanarySettings.fromMap,
      ),
      threatConnectIocSettings: pulumi.decodeOptionalObjectInput(
        map['threatConnectIocSettings'],
        FeedDetailsThreatConnectIocSettings.fromMap,
      ),
      threatConnectIocV3Settings: pulumi.decodeOptionalObjectInput(
        map['threatConnectIocV3Settings'],
        FeedDetailsThreatConnectIocV3Settings.fromMap,
      ),
      trellixHxAlertsSettings: pulumi.decodeOptionalObjectInput(
        map['trellixHxAlertsSettings'],
        FeedDetailsTrellixHxAlertsSettings.fromMap,
      ),
      trellixHxBulkAcqsSettings: pulumi.decodeOptionalObjectInput(
        map['trellixHxBulkAcqsSettings'],
        FeedDetailsTrellixHxBulkAcqsSettings.fromMap,
      ),
      trellixHxHostsSettings: pulumi.decodeOptionalObjectInput(
        map['trellixHxHostsSettings'],
        FeedDetailsTrellixHxHostsSettings.fromMap,
      ),
      webhookSettings: pulumi.decodeOptionalInput(
        map['webhookSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      workdaySettings: pulumi.decodeOptionalObjectInput(
        map['workdaySettings'],
        FeedDetailsWorkdaySettings.fromMap,
      ),
      workspaceActivitySettings: pulumi.decodeOptionalObjectInput(
        map['workspaceActivitySettings'],
        FeedDetailsWorkspaceActivitySettings.fromMap,
      ),
      workspaceAlertsSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceAlertsSettings'],
        FeedDetailsWorkspaceAlertsSettings.fromMap,
      ),
      workspaceChromeOsSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceChromeOsSettings'],
        FeedDetailsWorkspaceChromeOsSettings.fromMap,
      ),
      workspaceGroupsSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceGroupsSettings'],
        FeedDetailsWorkspaceGroupsSettings.fromMap,
      ),
      workspaceMobileSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceMobileSettings'],
        FeedDetailsWorkspaceMobileSettings.fromMap,
      ),
      workspacePrivilegesSettings: pulumi.decodeOptionalObjectInput(
        map['workspacePrivilegesSettings'],
        FeedDetailsWorkspacePrivilegesSettings.fromMap,
      ),
      workspaceUsersSettings: pulumi.decodeOptionalObjectInput(
        map['workspaceUsersSettings'],
        FeedDetailsWorkspaceUsersSettings.fromMap,
      ),
    );
  }
}
