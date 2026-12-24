// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_definition_info.dart';
import 'api_management_config.dart';
import 'auto_heal_rules.dart';
import 'azure_storage_info_value.dart';
import 'conn_string_info.dart';
import 'cors_settings.dart';
import 'experiments.dart';
import 'handler_mapping.dart';
import 'ip_security_restriction.dart';
import 'managed_pipeline_mode.dart';
import 'name_value_pair.dart';
import 'push_settings.dart';
import 'site_limits.dart';
import 'site_load_balancing.dart';
import 'virtual_application.dart';

/// Configuration of an App Service app.
class SiteConfig {
  /// Flag to use Managed Identity Creds for ACR pull
  final pulumi.Input<bool?>? acrUseManagedIdentityCreds;

  /// If using user managed identity, the user managed identity ClientId
  final pulumi.Input<String?>? acrUserManagedIdentityID;

  /// &lt;code&gt;true&lt;/code&gt; if Always On is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? alwaysOn;

  /// Information about the formal API definition for the app.
  final pulumi.Input<ApiDefinitionInfo?>? apiDefinition;

  /// Azure API management settings linked to the app.
  final pulumi.Input<ApiManagementConfig?>? apiManagementConfig;

  /// App command line to launch.
  final pulumi.Input<String?>? appCommandLine;

  /// Application settings. This property is not returned in response to normal create and read requests since it may contain sensitive information.
  final pulumi.Input<List<NameValuePair>?>? appSettings;

  /// &lt;code&gt;true&lt;/code&gt; if Auto Heal is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? autoHealEnabled;

  /// Auto Heal rules.
  final pulumi.Input<AutoHealRules?>? autoHealRules;

  /// Auto-swap slot name.
  final pulumi.Input<String?>? autoSwapSlotName;

  /// List of Azure Storage Accounts.
  final pulumi.Input<Map<String, AzureStorageInfoValue>?>? azureStorageAccounts;

  /// Connection strings. This property is not returned in response to normal create and read requests since it may contain sensitive information.
  final pulumi.Input<List<ConnStringInfo>?>? connectionStrings;

  /// Cross-Origin Resource Sharing (CORS) settings.
  final pulumi.Input<CorsSettings?>? cors;

  /// Default documents.
  final pulumi.Input<List<String>?>? defaultDocuments;

  /// &lt;code&gt;true&lt;/code&gt; if detailed error logging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? detailedErrorLoggingEnabled;

  /// Document root.
  final pulumi.Input<String?>? documentRoot;

  /// Maximum number of workers that a site can scale out to.
  /// This setting only applies to apps in plans where ElasticScaleEnabled is &lt;code&gt;true&lt;/code&gt;
  final pulumi.Input<int?>? elasticWebAppScaleLimit;

  /// This is work around for polymorphic types.
  final pulumi.Input<Experiments?>? experiments;

  /// State of FTP / FTPS service
  final pulumi.Input<dynamic>? ftpsState;

  /// Maximum number of workers that a site can scale out to.
  /// This setting only applies to the Consumption and Elastic Premium Plans
  final pulumi.Input<int?>? functionAppScaleLimit;

  /// Gets or sets a value indicating whether functions runtime scale monitoring is enabled. When enabled,
  /// the ScaleController will not monitor event sources directly, but will instead call to the
  /// runtime to get scale status.
  final pulumi.Input<bool?>? functionsRuntimeScaleMonitoringEnabled;

  /// Handler mappings.
  final pulumi.Input<List<HandlerMapping>?>? handlerMappings;

  /// Health check path
  final pulumi.Input<String?>? healthCheckPath;

  /// Http20Enabled: configures a web site to allow clients to connect over http2.0
  final pulumi.Input<bool?>? http20Enabled;

  /// Http20ProxyFlag: Configures a website to allow http2.0 to pass be proxied all the way to the app. 0 = disabled, 1 = pass through all http2 traffic, 2 = pass through gRPC only.
  final pulumi.Input<int?>? http20ProxyFlag;

  /// &lt;code&gt;true&lt;/code&gt; if HTTP logging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? httpLoggingEnabled;

  /// IP security restrictions for main.
  final pulumi.Input<List<IpSecurityRestriction>?>? ipSecurityRestrictions;

  /// Default action for main access restriction if no rules are matched.
  final pulumi.Input<dynamic>? ipSecurityRestrictionsDefaultAction;

  /// Java container.
  final pulumi.Input<String?>? javaContainer;

  /// Java container version.
  final pulumi.Input<String?>? javaContainerVersion;

  /// Java version.
  final pulumi.Input<String?>? javaVersion;

  /// Identity to use for Key Vault Reference authentication.
  final pulumi.Input<String?>? keyVaultReferenceIdentity;

  /// Site limits.
  final pulumi.Input<SiteLimits?>? limits;

  /// Linux App Framework and version
  final pulumi.Input<String?>? linuxFxVersion;

  /// Site load balancing.
  final pulumi.Input<SiteLoadBalancing?>? loadBalancing;

  /// &lt;code&gt;true&lt;/code&gt; to enable local MySQL; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? localMySqlEnabled;

  /// HTTP logs directory size limit.
  final pulumi.Input<int?>? logsDirectorySizeLimit;

  /// Managed pipeline mode.
  final pulumi.Input<ManagedPipelineMode?>? managedPipelineMode;

  /// Managed Service Identity Id
  final pulumi.Input<int?>? managedServiceIdentityId;

  /// Application metadata. This property cannot be retrieved, since it may contain secrets.
  final pulumi.Input<List<NameValuePair>?>? metadata;

  /// The minimum strength TLS cipher suite allowed for an application
  final pulumi.Input<dynamic>? minTlsCipherSuite;

  /// MinTlsVersion: configures the minimum version of TLS required for SSL requests
  final pulumi.Input<dynamic>? minTlsVersion;

  /// Number of minimum instance count for a site
  /// This setting only applies to the Elastic Plans
  final pulumi.Input<int?>? minimumElasticInstanceCount;

  /// .NET Framework version.
  final pulumi.Input<String?>? netFrameworkVersion;

  /// Version of Node.js.
  final pulumi.Input<String?>? nodeVersion;

  /// Number of workers.
  final pulumi.Input<int?>? numberOfWorkers;

  /// Version of PHP.
  final pulumi.Input<String?>? phpVersion;

  /// Version of PowerShell.
  final pulumi.Input<String?>? powerShellVersion;

  /// Number of preWarmed instances.
  /// This setting only applies to the Consumption and Elastic Plans
  final pulumi.Input<int?>? preWarmedInstanceCount;

  /// Property to allow or block all public traffic.
  final pulumi.Input<String?>? publicNetworkAccess;

  /// Publishing user name.
  final pulumi.Input<String?>? publishingUsername;

  /// Push endpoint settings.
  final pulumi.Input<PushSettings?>? push;

  /// Version of Python.
  final pulumi.Input<String?>? pythonVersion;

  /// &lt;code&gt;true&lt;/code&gt; if remote debugging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? remoteDebuggingEnabled;

  /// Remote debugging version.
  final pulumi.Input<String?>? remoteDebuggingVersion;

  /// &lt;code&gt;true&lt;/code&gt; if request tracing is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? requestTracingEnabled;

  /// Request tracing expiration time.
  final pulumi.Input<String?>? requestTracingExpirationTime;

  /// IP security restrictions for scm.
  final pulumi.Input<List<IpSecurityRestriction>?>? scmIpSecurityRestrictions;

  /// Default action for scm access restriction if no rules are matched.
  final pulumi.Input<dynamic>? scmIpSecurityRestrictionsDefaultAction;

  /// IP security restrictions for scm to use main.
  final pulumi.Input<bool?>? scmIpSecurityRestrictionsUseMain;

  /// ScmMinTlsVersion: configures the minimum version of TLS required for SSL requests for SCM site
  final pulumi.Input<dynamic>? scmMinTlsVersion;

  /// SCM type.
  final pulumi.Input<dynamic>? scmType;

  /// Tracing options.
  final pulumi.Input<String?>? tracingOptions;

  /// &lt;code&gt;true&lt;/code&gt; to use 32-bit worker process; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? use32BitWorkerProcess;

  /// Virtual applications.
  final pulumi.Input<List<VirtualApplication>?>? virtualApplications;

  /// Virtual Network name.
  final pulumi.Input<String?>? vnetName;

  /// The number of private ports assigned to this app. These will be assigned dynamically on runtime.
  final pulumi.Input<int?>? vnetPrivatePortsCount;

  /// Virtual Network Route All enabled. This causes all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied.
  final pulumi.Input<bool?>? vnetRouteAllEnabled;

  /// &lt;code&gt;true&lt;/code&gt; if WebSocket is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? webSocketsEnabled;

  /// Sets the time zone a site uses for generating timestamps. Compatible with Linux and Windows App Service. Setting the WEBSITE_TIME_ZONE app setting takes precedence over this config. For Linux, expects tz database values https://www.iana.org/time-zones (for a quick reference see https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). For Windows, expects one of the time zones listed under HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Time Zones
  final pulumi.Input<String?>? websiteTimeZone;

  /// Xenon App Framework and version
  final pulumi.Input<String?>? windowsFxVersion;

  /// Explicit Managed Service Identity Id
  final pulumi.Input<int?>? xManagedServiceIdentityId;

  /// Creates a new [SiteConfig].
  /// [acrUseManagedIdentityCreds] Flag to use Managed Identity Creds for ACR pull
  /// [acrUserManagedIdentityID] If using user managed identity, the user managed identity ClientId
  /// [alwaysOn] &lt;code&gt;true&lt;/code&gt; if Always On is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [apiDefinition] Information about the formal API definition for the app.
  /// [apiManagementConfig] Azure API management settings linked to the app.
  /// [appCommandLine] App command line to launch.
  /// [appSettings] Application settings. This property is not returned in response to normal create and read requests since it may contain sensitive information.
  /// [autoHealEnabled] &lt;code&gt;true&lt;/code&gt; if Auto Heal is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [autoHealRules] Auto Heal rules.
  /// [autoSwapSlotName] Auto-swap slot name.
  /// [azureStorageAccounts] List of Azure Storage Accounts.
  /// [connectionStrings] Connection strings. This property is not returned in response to normal create and read requests since it may contain sensitive information.
  /// [cors] Cross-Origin Resource Sharing (CORS) settings.
  /// [defaultDocuments] Default documents.
  /// [detailedErrorLoggingEnabled] &lt;code&gt;true&lt;/code&gt; if detailed error logging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [documentRoot] Document root.
  /// [elasticWebAppScaleLimit] Maximum number of workers that a site can scale out to.
  /// [experiments] This is work around for polymorphic types.
  /// [ftpsState] State of FTP / FTPS service
  /// [functionAppScaleLimit] Maximum number of workers that a site can scale out to.
  /// [functionsRuntimeScaleMonitoringEnabled] Gets or sets a value indicating whether functions runtime scale monitoring is enabled. When enabled,
  /// [handlerMappings] Handler mappings.
  /// [healthCheckPath] Health check path
  /// [http20Enabled] Http20Enabled: configures a web site to allow clients to connect over http2.0
  /// [http20ProxyFlag] Http20ProxyFlag: Configures a website to allow http2.0 to pass be proxied all the way to the app. 0 = disabled, 1 = pass through all http2 traffic, 2 = pass through gRPC only.
  /// [httpLoggingEnabled] &lt;code&gt;true&lt;/code&gt; if HTTP logging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [ipSecurityRestrictions] IP security restrictions for main.
  /// [ipSecurityRestrictionsDefaultAction] Default action for main access restriction if no rules are matched.
  /// [javaContainer] Java container.
  /// [javaContainerVersion] Java container version.
  /// [javaVersion] Java version.
  /// [keyVaultReferenceIdentity] Identity to use for Key Vault Reference authentication.
  /// [limits] Site limits.
  /// [linuxFxVersion] Linux App Framework and version
  /// [loadBalancing] Site load balancing.
  /// [localMySqlEnabled] &lt;code&gt;true&lt;/code&gt; to enable local MySQL; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [logsDirectorySizeLimit] HTTP logs directory size limit.
  /// [managedPipelineMode] Managed pipeline mode.
  /// [managedServiceIdentityId] Managed Service Identity Id
  /// [metadata] Application metadata. This property cannot be retrieved, since it may contain secrets.
  /// [minTlsCipherSuite] The minimum strength TLS cipher suite allowed for an application
  /// [minTlsVersion] MinTlsVersion: configures the minimum version of TLS required for SSL requests
  /// [minimumElasticInstanceCount] Number of minimum instance count for a site
  /// [netFrameworkVersion] .NET Framework version.
  /// [nodeVersion] Version of Node.js.
  /// [numberOfWorkers] Number of workers.
  /// [phpVersion] Version of PHP.
  /// [powerShellVersion] Version of PowerShell.
  /// [preWarmedInstanceCount] Number of preWarmed instances.
  /// [publicNetworkAccess] Property to allow or block all public traffic.
  /// [publishingUsername] Publishing user name.
  /// [push] Push endpoint settings.
  /// [pythonVersion] Version of Python.
  /// [remoteDebuggingEnabled] &lt;code&gt;true&lt;/code&gt; if remote debugging is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [remoteDebuggingVersion] Remote debugging version.
  /// [requestTracingEnabled] &lt;code&gt;true&lt;/code&gt; if request tracing is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [requestTracingExpirationTime] Request tracing expiration time.
  /// [scmIpSecurityRestrictions] IP security restrictions for scm.
  /// [scmIpSecurityRestrictionsDefaultAction] Default action for scm access restriction if no rules are matched.
  /// [scmIpSecurityRestrictionsUseMain] IP security restrictions for scm to use main.
  /// [scmMinTlsVersion] ScmMinTlsVersion: configures the minimum version of TLS required for SSL requests for SCM site
  /// [scmType] SCM type.
  /// [tracingOptions] Tracing options.
  /// [use32BitWorkerProcess] &lt;code&gt;true&lt;/code&gt; to use 32-bit worker process; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [virtualApplications] Virtual applications.
  /// [vnetName] Virtual Network name.
  /// [vnetPrivatePortsCount] The number of private ports assigned to this app. These will be assigned dynamically on runtime.
  /// [vnetRouteAllEnabled] Virtual Network Route All enabled. This causes all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied.
  /// [webSocketsEnabled] &lt;code&gt;true&lt;/code&gt; if WebSocket is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [websiteTimeZone] Sets the time zone a site uses for generating timestamps. Compatible with Linux and Windows App Service. Setting the WEBSITE_TIME_ZONE app setting takes precedence over this config. For Linux, expects tz database values https://www.iana.org/time-zones (for a quick reference see https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). For Windows, expects one of the time zones listed under HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Time Zones
  /// [windowsFxVersion] Xenon App Framework and version
  /// [xManagedServiceIdentityId] Explicit Managed Service Identity Id
  new({
    this.acrUseManagedIdentityCreds,
    this.acrUserManagedIdentityID,
    this.alwaysOn,
    this.apiDefinition,
    this.apiManagementConfig,
    this.appCommandLine,
    this.appSettings,
    this.autoHealEnabled,
    this.autoHealRules,
    this.autoSwapSlotName,
    this.azureStorageAccounts,
    this.connectionStrings,
    this.cors,
    this.defaultDocuments,
    this.detailedErrorLoggingEnabled,
    this.documentRoot,
    this.elasticWebAppScaleLimit,
    this.experiments,
    this.ftpsState,
    this.functionAppScaleLimit,
    this.functionsRuntimeScaleMonitoringEnabled,
    this.handlerMappings,
    this.healthCheckPath,
    pulumi.Input<bool?>? http20Enabled,
    this.http20ProxyFlag,
    this.httpLoggingEnabled,
    this.ipSecurityRestrictions,
    this.ipSecurityRestrictionsDefaultAction,
    this.javaContainer,
    this.javaContainerVersion,
    this.javaVersion,
    this.keyVaultReferenceIdentity,
    this.limits,
    this.linuxFxVersion,
    this.loadBalancing,
    pulumi.Input<bool?>? localMySqlEnabled,
    this.logsDirectorySizeLimit,
    this.managedPipelineMode,
    this.managedServiceIdentityId,
    this.metadata,
    this.minTlsCipherSuite,
    this.minTlsVersion,
    this.minimumElasticInstanceCount,
    pulumi.Input<String?>? netFrameworkVersion,
    this.nodeVersion,
    this.numberOfWorkers,
    this.phpVersion,
    this.powerShellVersion,
    this.preWarmedInstanceCount,
    this.publicNetworkAccess,
    this.publishingUsername,
    this.push,
    this.pythonVersion,
    this.remoteDebuggingEnabled,
    this.remoteDebuggingVersion,
    this.requestTracingEnabled,
    this.requestTracingExpirationTime,
    this.scmIpSecurityRestrictions,
    this.scmIpSecurityRestrictionsDefaultAction,
    this.scmIpSecurityRestrictionsUseMain,
    this.scmMinTlsVersion,
    this.scmType,
    this.tracingOptions,
    this.use32BitWorkerProcess,
    this.virtualApplications,
    this.vnetName,
    this.vnetPrivatePortsCount,
    this.vnetRouteAllEnabled,
    this.webSocketsEnabled,
    this.websiteTimeZone,
    this.windowsFxVersion,
    this.xManagedServiceIdentityId,
  }) : http20Enabled = http20Enabled ?? pulumi.Input.fromValue(true),
       localMySqlEnabled = localMySqlEnabled ?? pulumi.Input.fromValue(false),
       netFrameworkVersion =
           netFrameworkVersion ?? pulumi.Input.fromValue('v4.6');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrUseManagedIdentityCreds': ?acrUseManagedIdentityCreds,
      'acrUserManagedIdentityID': ?acrUserManagedIdentityID,
      'alwaysOn': ?alwaysOn,
      'apiDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDefinitionInfo,
            Map<String, dynamic>
          >(apiDefinition, (value) => value.toMap()),
      'apiManagementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApiManagementConfig,
            Map<String, dynamic>
          >(apiManagementConfig, (value) => value.toMap()),
      'appCommandLine': ?appCommandLine,
      'appSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<NameValuePair>,
            List<Map<String, dynamic>>
          >(
            appSettings,
            (value) =>
                pulumi.Input.encodeList<NameValuePair, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'autoHealEnabled': ?autoHealEnabled,
      'autoHealRules':
          ?pulumi.Input.mapOptionalInputValue<
            AutoHealRules,
            Map<String, dynamic>
          >(autoHealRules, (value) => value.toMap()),
      'autoSwapSlotName': ?autoSwapSlotName,
      'azureStorageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AzureStorageInfoValue>,
            Map<String, Map<String, dynamic>>
          >(
            azureStorageAccounts,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AzureStorageInfoValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnStringInfo>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<ConnStringInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            CorsSettings,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'defaultDocuments': ?defaultDocuments,
      'detailedErrorLoggingEnabled': ?detailedErrorLoggingEnabled,
      'documentRoot': ?documentRoot,
      'elasticWebAppScaleLimit': ?elasticWebAppScaleLimit,
      'experiments':
          ?pulumi.Input.mapOptionalInputValue<
            Experiments,
            Map<String, dynamic>
          >(experiments, (value) => value.toMap()),
      'ftpsState': ?ftpsState,
      'functionAppScaleLimit': ?functionAppScaleLimit,
      'functionsRuntimeScaleMonitoringEnabled':
          ?functionsRuntimeScaleMonitoringEnabled,
      'handlerMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<HandlerMapping>,
            List<Map<String, dynamic>>
          >(
            handlerMappings,
            (value) =>
                pulumi.Input.encodeList<HandlerMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'healthCheckPath': ?healthCheckPath,
      'http20Enabled': ?http20Enabled,
      'http20ProxyFlag': ?http20ProxyFlag,
      'httpLoggingEnabled': ?httpLoggingEnabled,
      'ipSecurityRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpSecurityRestriction>,
            List<Map<String, dynamic>>
          >(
            ipSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  IpSecurityRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipSecurityRestrictionsDefaultAction':
          ?ipSecurityRestrictionsDefaultAction,
      'javaContainer': ?javaContainer,
      'javaContainerVersion': ?javaContainerVersion,
      'javaVersion': ?javaVersion,
      'keyVaultReferenceIdentity': ?keyVaultReferenceIdentity,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<SiteLimits, Map<String, dynamic>>(
            limits,
            (value) => value.toMap(),
          ),
      'linuxFxVersion': ?linuxFxVersion,
      'loadBalancing':
          ?pulumi.Input.mapOptionalInputValue<SiteLoadBalancing, String>(
            loadBalancing,
            (value) => value.wireValue,
          ),
      'localMySqlEnabled': ?localMySqlEnabled,
      'logsDirectorySizeLimit': ?logsDirectorySizeLimit,
      'managedPipelineMode':
          ?pulumi.Input.mapOptionalInputValue<ManagedPipelineMode, String>(
            managedPipelineMode,
            (value) => value.wireValue,
          ),
      'managedServiceIdentityId': ?managedServiceIdentityId,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            List<NameValuePair>,
            List<Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeList<NameValuePair, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'minTlsCipherSuite': ?minTlsCipherSuite,
      'minTlsVersion': ?minTlsVersion,
      'minimumElasticInstanceCount': ?minimumElasticInstanceCount,
      'netFrameworkVersion': ?netFrameworkVersion,
      'nodeVersion': ?nodeVersion,
      'numberOfWorkers': ?numberOfWorkers,
      'phpVersion': ?phpVersion,
      'powerShellVersion': ?powerShellVersion,
      'preWarmedInstanceCount': ?preWarmedInstanceCount,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publishingUsername': ?publishingUsername,
      'push':
          ?pulumi.Input.mapOptionalInputValue<
            PushSettings,
            Map<String, dynamic>
          >(push, (value) => value.toMap()),
      'pythonVersion': ?pythonVersion,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'remoteDebuggingVersion': ?remoteDebuggingVersion,
      'requestTracingEnabled': ?requestTracingEnabled,
      'requestTracingExpirationTime': ?requestTracingExpirationTime,
      'scmIpSecurityRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpSecurityRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  IpSecurityRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmIpSecurityRestrictionsDefaultAction':
          ?scmIpSecurityRestrictionsDefaultAction,
      'scmIpSecurityRestrictionsUseMain': ?scmIpSecurityRestrictionsUseMain,
      'scmMinTlsVersion': ?scmMinTlsVersion,
      'scmType': ?scmType,
      'tracingOptions': ?tracingOptions,
      'use32BitWorkerProcess': ?use32BitWorkerProcess,
      'virtualApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualApplication>,
            List<Map<String, dynamic>>
          >(
            virtualApplications,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vnetName': ?vnetName,
      'vnetPrivatePortsCount': ?vnetPrivatePortsCount,
      'vnetRouteAllEnabled': ?vnetRouteAllEnabled,
      'webSocketsEnabled': ?webSocketsEnabled,
      'websiteTimeZone': ?websiteTimeZone,
      'windowsFxVersion': ?windowsFxVersion,
      'xManagedServiceIdentityId': ?xManagedServiceIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrUseManagedIdentityCreds: pulumi.decodeOptionalInput(
        map['acrUseManagedIdentityCreds'],
        pulumi.decodeBool,
      ),
      acrUserManagedIdentityID: pulumi.decodeOptionalInput(
        map['acrUserManagedIdentityID'],
        pulumi.decodeString,
      ),
      alwaysOn: pulumi.decodeOptionalInput(map['alwaysOn'], pulumi.decodeBool),
      apiDefinition: pulumi.decodeOptionalObjectInput(
        map['apiDefinition'],
        ApiDefinitionInfo.fromMap,
      ),
      apiManagementConfig: pulumi.decodeOptionalObjectInput(
        map['apiManagementConfig'],
        ApiManagementConfig.fromMap,
      ),
      appCommandLine: pulumi.decodeOptionalInput(
        map['appCommandLine'],
        pulumi.decodeString,
      ),
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeObjectList(value, NameValuePair.fromMap),
      ),
      autoHealEnabled: pulumi.decodeOptionalInput(
        map['autoHealEnabled'],
        pulumi.decodeBool,
      ),
      autoHealRules: pulumi.decodeOptionalObjectInput(
        map['autoHealRules'],
        AutoHealRules.fromMap,
      ),
      autoSwapSlotName: pulumi.decodeOptionalInput(
        map['autoSwapSlotName'],
        pulumi.decodeString,
      ),
      azureStorageAccounts: pulumi.decodeOptionalInput(
        map['azureStorageAccounts'],
        (value) => pulumi.decodeObjectMap(value, AzureStorageInfoValue.fromMap),
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(value, ConnStringInfo.fromMap),
      ),
      cors: pulumi.decodeOptionalObjectInput(map['cors'], CorsSettings.fromMap),
      defaultDocuments: pulumi.decodeOptionalInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      detailedErrorLoggingEnabled: pulumi.decodeOptionalInput(
        map['detailedErrorLoggingEnabled'],
        pulumi.decodeBool,
      ),
      documentRoot: pulumi.decodeOptionalInput(
        map['documentRoot'],
        pulumi.decodeString,
      ),
      elasticWebAppScaleLimit: pulumi.decodeOptionalInput(
        map['elasticWebAppScaleLimit'],
        pulumi.decodeInt,
      ),
      experiments: pulumi.decodeOptionalObjectInput(
        map['experiments'],
        Experiments.fromMap,
      ),
      ftpsState: pulumi.decodeOptionalInput(map['ftpsState'], (value) => value),
      functionAppScaleLimit: pulumi.decodeOptionalInput(
        map['functionAppScaleLimit'],
        pulumi.decodeInt,
      ),
      functionsRuntimeScaleMonitoringEnabled: pulumi.decodeOptionalInput(
        map['functionsRuntimeScaleMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      handlerMappings: pulumi.decodeOptionalInput(
        map['handlerMappings'],
        (value) => pulumi.decodeObjectList(value, HandlerMapping.fromMap),
      ),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      http20Enabled: pulumi.decodeOptionalInput(
        map['http20Enabled'],
        pulumi.decodeBool,
      ),
      http20ProxyFlag: pulumi.decodeOptionalInput(
        map['http20ProxyFlag'],
        pulumi.decodeInt,
      ),
      httpLoggingEnabled: pulumi.decodeOptionalInput(
        map['httpLoggingEnabled'],
        pulumi.decodeBool,
      ),
      ipSecurityRestrictions: pulumi.decodeOptionalInput(
        map['ipSecurityRestrictions'],
        (value) =>
            pulumi.decodeObjectList(value, IpSecurityRestriction.fromMap),
      ),
      ipSecurityRestrictionsDefaultAction: pulumi.decodeOptionalInput(
        map['ipSecurityRestrictionsDefaultAction'],
        (value) => value,
      ),
      javaContainer: pulumi.decodeOptionalInput(
        map['javaContainer'],
        pulumi.decodeString,
      ),
      javaContainerVersion: pulumi.decodeOptionalInput(
        map['javaContainerVersion'],
        pulumi.decodeString,
      ),
      javaVersion: pulumi.decodeOptionalInput(
        map['javaVersion'],
        pulumi.decodeString,
      ),
      keyVaultReferenceIdentity: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentity'],
        pulumi.decodeString,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        SiteLimits.fromMap,
      ),
      linuxFxVersion: pulumi.decodeOptionalInput(
        map['linuxFxVersion'],
        pulumi.decodeString,
      ),
      loadBalancing: pulumi.decodeEnumOptionalInput(
        map['loadBalancing'],
        SiteLoadBalancing.fromValue,
      ),
      localMySqlEnabled: pulumi.decodeOptionalInput(
        map['localMySqlEnabled'],
        pulumi.decodeBool,
      ),
      logsDirectorySizeLimit: pulumi.decodeOptionalInput(
        map['logsDirectorySizeLimit'],
        pulumi.decodeInt,
      ),
      managedPipelineMode: pulumi.decodeEnumOptionalInput(
        map['managedPipelineMode'],
        ManagedPipelineMode.fromValue,
      ),
      managedServiceIdentityId: pulumi.decodeOptionalInput(
        map['managedServiceIdentityId'],
        pulumi.decodeInt,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, NameValuePair.fromMap),
      ),
      minTlsCipherSuite: pulumi.decodeOptionalInput(
        map['minTlsCipherSuite'],
        (value) => value,
      ),
      minTlsVersion: pulumi.decodeOptionalInput(
        map['minTlsVersion'],
        (value) => value,
      ),
      minimumElasticInstanceCount: pulumi.decodeOptionalInput(
        map['minimumElasticInstanceCount'],
        pulumi.decodeInt,
      ),
      netFrameworkVersion: pulumi.decodeOptionalInput(
        map['netFrameworkVersion'],
        pulumi.decodeString,
      ),
      nodeVersion: pulumi.decodeOptionalInput(
        map['nodeVersion'],
        pulumi.decodeString,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      phpVersion: pulumi.decodeOptionalInput(
        map['phpVersion'],
        pulumi.decodeString,
      ),
      powerShellVersion: pulumi.decodeOptionalInput(
        map['powerShellVersion'],
        pulumi.decodeString,
      ),
      preWarmedInstanceCount: pulumi.decodeOptionalInput(
        map['preWarmedInstanceCount'],
        pulumi.decodeInt,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publishingUsername: pulumi.decodeOptionalInput(
        map['publishingUsername'],
        pulumi.decodeString,
      ),
      push: pulumi.decodeOptionalObjectInput(map['push'], PushSettings.fromMap),
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      remoteDebuggingEnabled: pulumi.decodeOptionalInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      remoteDebuggingVersion: pulumi.decodeOptionalInput(
        map['remoteDebuggingVersion'],
        pulumi.decodeString,
      ),
      requestTracingEnabled: pulumi.decodeOptionalInput(
        map['requestTracingEnabled'],
        pulumi.decodeBool,
      ),
      requestTracingExpirationTime: pulumi.decodeOptionalInput(
        map['requestTracingExpirationTime'],
        pulumi.decodeString,
      ),
      scmIpSecurityRestrictions: pulumi.decodeOptionalInput(
        map['scmIpSecurityRestrictions'],
        (value) =>
            pulumi.decodeObjectList(value, IpSecurityRestriction.fromMap),
      ),
      scmIpSecurityRestrictionsDefaultAction: pulumi.decodeOptionalInput(
        map['scmIpSecurityRestrictionsDefaultAction'],
        (value) => value,
      ),
      scmIpSecurityRestrictionsUseMain: pulumi.decodeOptionalInput(
        map['scmIpSecurityRestrictionsUseMain'],
        pulumi.decodeBool,
      ),
      scmMinTlsVersion: pulumi.decodeOptionalInput(
        map['scmMinTlsVersion'],
        (value) => value,
      ),
      scmType: pulumi.decodeOptionalInput(map['scmType'], (value) => value),
      tracingOptions: pulumi.decodeOptionalInput(
        map['tracingOptions'],
        pulumi.decodeString,
      ),
      use32BitWorkerProcess: pulumi.decodeOptionalInput(
        map['use32BitWorkerProcess'],
        pulumi.decodeBool,
      ),
      virtualApplications: pulumi.decodeOptionalInput(
        map['virtualApplications'],
        (value) => pulumi.decodeObjectList(value, VirtualApplication.fromMap),
      ),
      vnetName: pulumi.decodeOptionalInput(
        map['vnetName'],
        pulumi.decodeString,
      ),
      vnetPrivatePortsCount: pulumi.decodeOptionalInput(
        map['vnetPrivatePortsCount'],
        pulumi.decodeInt,
      ),
      vnetRouteAllEnabled: pulumi.decodeOptionalInput(
        map['vnetRouteAllEnabled'],
        pulumi.decodeBool,
      ),
      webSocketsEnabled: pulumi.decodeOptionalInput(
        map['webSocketsEnabled'],
        pulumi.decodeBool,
      ),
      websiteTimeZone: pulumi.decodeOptionalInput(
        map['websiteTimeZone'],
        pulumi.decodeString,
      ),
      windowsFxVersion: pulumi.decodeOptionalInput(
        map['windowsFxVersion'],
        pulumi.decodeString,
      ),
      xManagedServiceIdentityId: pulumi.decodeOptionalInput(
        map['xManagedServiceIdentityId'],
        pulumi.decodeInt,
      ),
    );
  }
}
