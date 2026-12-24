// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_login_information.dart';
import 'infrastructure.dart';
import 'log_analytics_workspace_config.dart';
import 'on_premise_property.dart';
import 'upload_service_principal.dart';
import 'upload_watermark.dart';

/// The data controller properties.
class DataControllerProperties {
  /// Deprecated. Azure Arc Data Services data controller no longer expose any endpoint. All traffic are exposed through Kubernetes native API.
  final pulumi.Input<BasicLoginInformation?>? basicLoginInformation;

  /// If a CustomLocation is provided, this contains the ARM id of the connected cluster the custom location belongs to.
  final pulumi.Input<String?>? clusterId;

  /// If a CustomLocation is provided, this contains the ARM id of the extension the custom location belongs to.
  final pulumi.Input<String?>? extensionId;

  /// The infrastructure the data controller is running on.
  final pulumi.Input<Infrastructure?>? infrastructure;

  /// The raw kubernetes information
  final pulumi.Input<dynamic>? k8sRaw;

  /// Last uploaded date from Kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? lastUploadedDate;

  /// Log analytics workspace id and primary key
  final pulumi.Input<LogAnalyticsWorkspaceConfig?>? logAnalyticsWorkspaceConfig;

  /// Login credential for logs dashboard on the Kubernetes cluster.
  final pulumi.Input<BasicLoginInformation?>? logsDashboardCredential;

  /// Login credential for metrics dashboard on the Kubernetes cluster.
  final pulumi.Input<BasicLoginInformation?>? metricsDashboardCredential;

  /// Properties from the Kubernetes data controller
  final pulumi.Input<OnPremiseProperty?>? onPremiseProperty;

  /// Deprecated. Service principal is deprecated in favor of Arc Kubernetes service extension managed identity.
  final pulumi.Input<UploadServicePrincipal?>? uploadServicePrincipal;

  /// Properties on upload watermark.  Mostly timestamp for each upload data type
  final pulumi.Input<UploadWatermark?>? uploadWatermark;

  /// Creates a new [DataControllerProperties].
  /// [basicLoginInformation] Deprecated. Azure Arc Data Services data controller no longer expose any endpoint. All traffic are exposed through Kubernetes native API.
  /// [clusterId] If a CustomLocation is provided, this contains the ARM id of the connected cluster the custom location belongs to.
  /// [extensionId] If a CustomLocation is provided, this contains the ARM id of the extension the custom location belongs to.
  /// [infrastructure] The infrastructure the data controller is running on.
  /// [k8sRaw] The raw kubernetes information
  /// [lastUploadedDate] Last uploaded date from Kubernetes cluster. Defaults to current date time
  /// [logAnalyticsWorkspaceConfig] Log analytics workspace id and primary key
  /// [logsDashboardCredential] Login credential for logs dashboard on the Kubernetes cluster.
  /// [metricsDashboardCredential] Login credential for metrics dashboard on the Kubernetes cluster.
  /// [onPremiseProperty] Properties from the Kubernetes data controller
  /// [uploadServicePrincipal] Deprecated. Service principal is deprecated in favor of Arc Kubernetes service extension managed identity.
  /// [uploadWatermark] Properties on upload watermark.  Mostly timestamp for each upload data type
  new({
    this.basicLoginInformation,
    this.clusterId,
    this.extensionId,
    pulumi.Input<Infrastructure?>? infrastructure,
    this.k8sRaw,
    this.lastUploadedDate,
    this.logAnalyticsWorkspaceConfig,
    this.logsDashboardCredential,
    this.metricsDashboardCredential,
    this.onPremiseProperty,
    this.uploadServicePrincipal,
    this.uploadWatermark,
  }) : infrastructure =
           infrastructure ??
           pulumi.Input.fromValue(Infrastructure.fromValue('other'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformation,
            Map<String, dynamic>
          >(basicLoginInformation, (value) => value.toMap()),
      'clusterId': ?clusterId,
      'extensionId': ?extensionId,
      'infrastructure':
          ?pulumi.Input.mapOptionalInputValue<Infrastructure, String>(
            infrastructure,
            (value) => value.wireValue,
          ),
      'k8sRaw': ?k8sRaw,
      'lastUploadedDate': ?lastUploadedDate,
      'logAnalyticsWorkspaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalyticsWorkspaceConfig,
            Map<String, dynamic>
          >(logAnalyticsWorkspaceConfig, (value) => value.toMap()),
      'logsDashboardCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformation,
            Map<String, dynamic>
          >(logsDashboardCredential, (value) => value.toMap()),
      'metricsDashboardCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformation,
            Map<String, dynamic>
          >(metricsDashboardCredential, (value) => value.toMap()),
      'onPremiseProperty':
          ?pulumi.Input.mapOptionalInputValue<
            OnPremiseProperty,
            Map<String, dynamic>
          >(onPremiseProperty, (value) => value.toMap()),
      'uploadServicePrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            UploadServicePrincipal,
            Map<String, dynamic>
          >(uploadServicePrincipal, (value) => value.toMap()),
      'uploadWatermark':
          ?pulumi.Input.mapOptionalInputValue<
            UploadWatermark,
            Map<String, dynamic>
          >(uploadWatermark, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicLoginInformation: pulumi.decodeOptionalObjectInput(
        map['basicLoginInformation'],
        BasicLoginInformation.fromMap,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      extensionId: pulumi.decodeOptionalInput(
        map['extensionId'],
        pulumi.decodeString,
      ),
      infrastructure: pulumi.decodeEnumOptionalInput(
        map['infrastructure'],
        Infrastructure.fromValue,
      ),
      k8sRaw: pulumi.decodeOptionalInput(map['k8sRaw'], (value) => value),
      lastUploadedDate: pulumi.decodeOptionalInput(
        map['lastUploadedDate'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceConfig: pulumi.decodeOptionalObjectInput(
        map['logAnalyticsWorkspaceConfig'],
        LogAnalyticsWorkspaceConfig.fromMap,
      ),
      logsDashboardCredential: pulumi.decodeOptionalObjectInput(
        map['logsDashboardCredential'],
        BasicLoginInformation.fromMap,
      ),
      metricsDashboardCredential: pulumi.decodeOptionalObjectInput(
        map['metricsDashboardCredential'],
        BasicLoginInformation.fromMap,
      ),
      onPremiseProperty: pulumi.decodeOptionalObjectInput(
        map['onPremiseProperty'],
        OnPremiseProperty.fromMap,
      ),
      uploadServicePrincipal: pulumi.decodeOptionalObjectInput(
        map['uploadServicePrincipal'],
        UploadServicePrincipal.fromMap,
      ),
      uploadWatermark: pulumi.decodeOptionalObjectInput(
        map['uploadWatermark'],
        UploadWatermark.fromMap,
      ),
    );
  }
}
