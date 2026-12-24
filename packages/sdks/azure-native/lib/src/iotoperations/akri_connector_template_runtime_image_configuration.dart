// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_bucketized_allocation.dart';
import 'akri_connector_template_persistent_volume_claim.dart';
import 'akri_connector_template_runtime_image_configuration_settings.dart';
import 'akri_connector_template_trust_list.dart';
import 'akri_connectors_secret.dart';

/// AkriConnectorTemplateRuntimeImageConfiguration properties.
class const AkriConnectorTemplateRuntimeImageConfiguration({
  /// Additional configuration for the image of the managed configuration.
  final pulumi.Input<Map<String, String>?>? additionalConfiguration,

  /// Allocation settings for the managed configuration.
  final pulumi.Input<AkriConnectorTemplateBucketizedAllocation?>? allocation,

  /// The image configuration settings.
  required final pulumi.Input<
    AkriConnectorTemplateRuntimeImageConfigurationSettings
  >
  imageConfigurationSettings,

  /// Managed configuration types.
  /// Expected value is 'ImageConfiguration'.
  required final pulumi.Input<String> managedConfigurationType,

  /// The persistent volume claim templates for the managed configuration.
  /// See https://raw.githubusercontent.com/kubernetes/kubernetes/refs/heads/master/api/openapi-spec/v3/apis__apps__v1_openapi.json.
  final pulumi.Input<List<dynamic>?>? persistentVolumeClaimTemplates,

  /// The persistent volume claims for the managed configuration.
  final pulumi.Input<List<AkriConnectorTemplatePersistentVolumeClaim>?>?
  persistentVolumeClaims,

  /// Connector secrets that will be mounted onto all connector instances.
  final pulumi.Input<List<AkriConnectorsSecret>?>? secrets,

  /// Trust list for the connector. This is used to specify the certificates that all connector instances should trust.
  final pulumi.Input<AkriConnectorTemplateTrustList?>? trustSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'allocation':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateBucketizedAllocation,
            Map<String, dynamic>
          >(allocation, (value) => value.toMap()),
      'imageConfigurationSettings':
          pulumi.Input.mapInputValue<
            AkriConnectorTemplateRuntimeImageConfigurationSettings,
            Map<String, dynamic>
          >(imageConfigurationSettings, (value) => value.toMap()),
      'managedConfigurationType': managedConfigurationType,
      'persistentVolumeClaimTemplates': ?persistentVolumeClaimTemplates,
      'persistentVolumeClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<AkriConnectorTemplatePersistentVolumeClaim>,
            List<Map<String, dynamic>>
          >(
            persistentVolumeClaims,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorTemplatePersistentVolumeClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AkriConnectorsSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorsSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateTrustList,
            Map<String, dynamic>
          >(trustSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptionalInput(
        map['additionalConfiguration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      allocation: pulumi.decodeOptionalObjectInput(
        map['allocation'],
        AkriConnectorTemplateBucketizedAllocation.fromMap,
      ),
      imageConfigurationSettings: pulumi.decodeObjectInput(
        map['imageConfigurationSettings'],
        AkriConnectorTemplateRuntimeImageConfigurationSettings.fromMap,
      ),
      managedConfigurationType: pulumi.decodeInput(
        map['managedConfigurationType'],
        pulumi.decodeString,
      ),
      persistentVolumeClaimTemplates: pulumi.decodeOptionalInput(
        map['persistentVolumeClaimTemplates'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      persistentVolumeClaims: pulumi.decodeOptionalInput(
        map['persistentVolumeClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          AkriConnectorTemplatePersistentVolumeClaim.fromMap,
        ),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, AkriConnectorsSecret.fromMap),
      ),
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        AkriConnectorTemplateTrustList.fromMap,
      ),
    );
  }
}
