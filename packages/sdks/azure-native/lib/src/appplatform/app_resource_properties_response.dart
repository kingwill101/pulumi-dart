// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_vnet_addons_response.dart';
import 'custom_persistent_disk_resource_response.dart';
import 'ingress_settings_response.dart';
import 'loaded_certificate_response.dart';
import 'persistent_disk_response.dart';
import 'secret_response.dart';
import 'temporary_disk_response.dart';

/// App resource properties payload
class AppResourcePropertiesResponse {
  /// Collection of addons
  final pulumi.Input<Map<String, dynamic>?>? addonConfigs;

  /// List of custom persistent disks
  final pulumi.Input<List<CustomPersistentDiskResourceResponse>?>?
  customPersistentDisks;

  /// Indicate if end to end TLS is enabled.
  final pulumi.Input<bool?>? enableEndToEndTLS;

  /// Fully qualified dns Name.
  final pulumi.Input<String> fqdn;

  /// Indicate if only https is allowed.
  final pulumi.Input<bool?>? httpsOnly;

  /// App ingress settings payload.
  final pulumi.Input<IngressSettingsResponse?>? ingressSettings;

  /// Collection of loaded certificates
  final pulumi.Input<List<LoadedCertificateResponse>?>? loadedCertificates;

  /// Persistent disk settings
  final pulumi.Input<PersistentDiskResponse?>? persistentDisk;

  /// Provisioning state of the App
  final pulumi.Input<String> provisioningState;

  /// Indicates whether the App exposes public endpoint
  final pulumi.Input<bool?>? public;

  /// Collection of auth secrets
  final pulumi.Input<List<SecretResponse>?>? secrets;

  /// Temporary disk settings
  final pulumi.Input<TemporaryDiskResponse?>? temporaryDisk;

  /// State of test endpoint auth.
  final pulumi.Input<String?>? testEndpointAuthState;

  /// URL of the App
  final pulumi.Input<String> url;

  /// Additional App settings in vnet injection instance
  final pulumi.Input<AppVNetAddonsResponse?>? vnetAddons;

  /// The workload profile used for this app. Supported for Consumption + Dedicated plan.
  final pulumi.Input<String?>? workloadProfileName;

  /// Creates a new [AppResourcePropertiesResponse].
  /// [addonConfigs] Collection of addons
  /// [customPersistentDisks] List of custom persistent disks
  /// [enableEndToEndTLS] Indicate if end to end TLS is enabled.
  /// [fqdn] Fully qualified dns Name.
  /// [httpsOnly] Indicate if only https is allowed.
  /// [ingressSettings] App ingress settings payload.
  /// [loadedCertificates] Collection of loaded certificates
  /// [persistentDisk] Persistent disk settings
  /// [provisioningState] Provisioning state of the App
  /// [public] Indicates whether the App exposes public endpoint
  /// [secrets] Collection of auth secrets
  /// [temporaryDisk] Temporary disk settings
  /// [testEndpointAuthState] State of test endpoint auth.
  /// [url] URL of the App
  /// [vnetAddons] Additional App settings in vnet injection instance
  /// [workloadProfileName] The workload profile used for this app. Supported for Consumption + Dedicated plan.
  new({
    this.addonConfigs,
    this.customPersistentDisks,
    pulumi.Input<bool?>? enableEndToEndTLS,
    required this.fqdn,
    pulumi.Input<bool?>? httpsOnly,
    this.ingressSettings,
    this.loadedCertificates,
    this.persistentDisk,
    required this.provisioningState,
    this.public,
    this.secrets,
    this.temporaryDisk,
    pulumi.Input<String?>? testEndpointAuthState,
    required this.url,
    this.vnetAddons,
    this.workloadProfileName,
  }) : enableEndToEndTLS = enableEndToEndTLS ?? pulumi.Input.fromValue(false),
       httpsOnly = httpsOnly ?? pulumi.Input.fromValue(false),
       testEndpointAuthState =
           testEndpointAuthState ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonConfigs': ?addonConfigs,
      'customPersistentDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomPersistentDiskResourceResponse>,
            List<Map<String, dynamic>>
          >(
            customPersistentDisks,
            (value) =>
                pulumi.Input.encodeList<
                  CustomPersistentDiskResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableEndToEndTLS': ?enableEndToEndTLS,
      'fqdn': fqdn,
      'httpsOnly': ?httpsOnly,
      'ingressSettings':
          ?pulumi.Input.mapOptionalInputValue<
            IngressSettingsResponse,
            Map<String, dynamic>
          >(ingressSettings, (value) => value.toMap()),
      'loadedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadedCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            loadedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  LoadedCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'persistentDisk':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentDiskResponse,
            Map<String, dynamic>
          >(persistentDisk, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'public': ?public,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretResponse>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<SecretResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'temporaryDisk':
          ?pulumi.Input.mapOptionalInputValue<
            TemporaryDiskResponse,
            Map<String, dynamic>
          >(temporaryDisk, (value) => value.toMap()),
      'testEndpointAuthState': ?testEndpointAuthState,
      'url': url,
      'vnetAddons':
          ?pulumi.Input.mapOptionalInputValue<
            AppVNetAddonsResponse,
            Map<String, dynamic>
          >(vnetAddons, (value) => value.toMap()),
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonConfigs: pulumi.decodeOptionalInput(
        map['addonConfigs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      customPersistentDisks: pulumi.decodeOptionalInput(
        map['customPersistentDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomPersistentDiskResourceResponse.fromMap,
        ),
      ),
      enableEndToEndTLS: pulumi.decodeOptionalInput(
        map['enableEndToEndTLS'],
        pulumi.decodeBool,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      ingressSettings: pulumi.decodeOptionalObjectInput(
        map['ingressSettings'],
        IngressSettingsResponse.fromMap,
      ),
      loadedCertificates: pulumi.decodeOptionalInput(
        map['loadedCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, LoadedCertificateResponse.fromMap),
      ),
      persistentDisk: pulumi.decodeOptionalObjectInput(
        map['persistentDisk'],
        PersistentDiskResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, SecretResponse.fromMap),
      ),
      temporaryDisk: pulumi.decodeOptionalObjectInput(
        map['temporaryDisk'],
        TemporaryDiskResponse.fromMap,
      ),
      testEndpointAuthState: pulumi.decodeOptionalInput(
        map['testEndpointAuthState'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      vnetAddons: pulumi.decodeOptionalObjectInput(
        map['vnetAddons'],
        AppVNetAddonsResponse.fromMap,
      ),
      workloadProfileName: pulumi.decodeOptionalInput(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
