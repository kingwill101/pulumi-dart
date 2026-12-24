// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_addons_config.dart';
import 'google_cloud_apigee_v1_properties.dart';
import 'organization_billing_type.dart';
import 'organization_runtime_type.dart';
import 'organization_type.dart';

/// {@template pulumi_apigee_v1_organization_args_doc}
/// The set of arguments for Organization.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_organization_args_doc}
class const OrganizationArgs({
  /// Addon configurations of the Apigee organization.
  final pulumi.Input<GoogleCloudApigeeV1AddonsConfig?>? addonsConfig,

  /// DEPRECATED: This field will eventually be deprecated and replaced with a differently-named field. Primary Google Cloud region for analytics data storage. For valid values, see [Create an Apigee organization](https://cloud.google.com/apigee/docs/api-platform/get-started/create-org).
  required final pulumi.Input<String> analyticsRegion,

  /// Cloud KMS key name used for encrypting API consumer data. Required for US/EU regions when [BillingType](#BillingType) is `SUBSCRIPTION`. When [BillingType](#BillingType) is `EVALUATION` or the region is not US/EU, a Google-Managed encryption key will be used. Format: `projects/*/locations/*/keyRings/*/cryptoKeys/*`
  final pulumi.Input<String?>? apiConsumerDataEncryptionKeyName,

  /// This field is needed only for customers with control plane in US or EU. Apigee stores some control plane data only in single region. This field determines which single region Apigee should use. For example: "us-west1" when control plane is in US or "europe-west2" when control plane is in EU.
  final pulumi.Input<String?>? apiConsumerDataLocation,

  /// Not used by Apigee.
  final pulumi.Input<List<String>?>? attributes,

  /// Compute Engine network used for Service Networking to be peered with Apigee runtime instances. See [Getting started with the Service Networking API](https://cloud.google.com/service-infrastructure/docs/service-networking/getting-started). Valid only when [RuntimeType](#RuntimeType) is set to `CLOUD`. The value must be set before the creation of a runtime instance and can be updated only when there are no runtime instances. For example: `default`. Apigee also supports shared VPC (that is, the host network project is not the same as the one that is peering with Apigee). See [Shared VPC overview](https://cloud.google.com/vpc/docs/shared-vpc). To use a shared VPC network, use the following format: `projects/{host-project-id}/{region}/networks/{network-name}`. For example: `projects/my-sharedvpc-host/global/networks/mynetwork` **Note:** Not supported for Apigee hybrid.
  final pulumi.Input<String?>? authorizedNetwork,

  /// Billing type of the Apigee organization. See [Apigee pricing](https://cloud.google.com/apigee/pricing).
  final pulumi.Input<OrganizationBillingType?>? billingType,

  /// Cloud KMS key name used for encrypting control plane data that is stored in a multi region. Required when [BillingType](#BillingType) is `SUBSCRIPTION`. When [BillingType](#BillingType) is `EVALUATION`, a Google-Managed encryption key will be used. Format: `projects/*/locations/*/keyRings/*/cryptoKeys/*`
  final pulumi.Input<String?>? controlPlaneEncryptionKeyName,

  /// Not used by Apigee.
  final pulumi.Input<String?>? customerName,

  /// Description of the Apigee organization.
  final pulumi.Input<String?>? description,

  /// Optional. Flag that specifies whether the VPC Peering through Private Google Access should be disabled between the consumer network and Apigee. Valid only when RuntimeType is set to CLOUD. Required if an authorizedNetwork on the consumer project is not provided, in which case the flag should be set to true. The value must be set before the creation of any Apigee runtime instance and can be updated only when there are no runtime instances. **Note:** Apigee will be deprecating the vpc peering model that requires you to provide 'authorizedNetwork', by making the non-peering model as the default way of provisioning Apigee organization in future. So, this will be a temporary flag to enable the transition. Not supported for Apigee hybrid.
  final pulumi.Input<bool?>? disableVpcPeering,

  /// Display name for the Apigee organization. Unused, but reserved for future use.
  final pulumi.Input<String?>? displayName,

  /// Required. Name of the Google Cloud project in which to associate the Apigee organization. Pass the information as a query parameter using the following structure in your request: `projects/`
  required final pulumi.Input<String> parent,

  /// Configuration for the Portals settings.
  final pulumi.Input<bool?>? portalDisabled,

  /// Properties defined in the Apigee organization profile.
  final pulumi.Input<GoogleCloudApigeeV1Properties?>? properties,

  /// Cloud KMS key name used for encrypting the data that is stored and replicated across runtime instances. Update is not allowed after the organization is created. Required when [RuntimeType](#RuntimeType) is `CLOUD`. If not specified when [RuntimeType](#RuntimeType) is `TRIAL`, a Google-Managed encryption key will be used. For example: "projects/foo/locations/us/keyRings/bar/cryptoKeys/baz". **Note:** Not supported for Apigee hybrid.
  final pulumi.Input<String?>? runtimeDatabaseEncryptionKeyName,

  /// Runtime type of the Apigee organization based on the Apigee subscription purchased.
  required final pulumi.Input<OrganizationRuntimeType> runtimeType_,

  /// Not used by Apigee.
  final pulumi.Input<OrganizationType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1AddonsConfig,
            Map<String, dynamic>
          >(addonsConfig, (value) => value.toMap()),
      'analyticsRegion': analyticsRegion,
      'apiConsumerDataEncryptionKeyName': ?apiConsumerDataEncryptionKeyName,
      'apiConsumerDataLocation': ?apiConsumerDataLocation,
      'attributes': ?attributes,
      'authorizedNetwork': ?authorizedNetwork,
      'billingType':
          ?pulumi.Input.mapOptionalInputValue<OrganizationBillingType, String>(
            billingType,
            (value) => value.wireValue,
          ),
      'controlPlaneEncryptionKeyName': ?controlPlaneEncryptionKeyName,
      'customerName': ?customerName,
      'description': ?description,
      'disableVpcPeering': ?disableVpcPeering,
      'displayName': ?displayName,
      'parent': parent,
      'portalDisabled': ?portalDisabled,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1Properties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'runtimeDatabaseEncryptionKeyName': ?runtimeDatabaseEncryptionKeyName,
      'runtimeType':
          pulumi.Input.mapInputValue<OrganizationRuntimeType, String>(
            runtimeType_,
            (value) => value.wireValue,
          ),
      'type': ?pulumi.Input.mapOptionalInputValue<OrganizationType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsConfig: pulumi.decodeOptionalObjectInput(
        map['addonsConfig'],
        GoogleCloudApigeeV1AddonsConfig.fromMap,
      ),
      analyticsRegion: pulumi.decodeInput(
        map['analyticsRegion'],
        pulumi.decodeString,
      ),
      apiConsumerDataEncryptionKeyName: pulumi.decodeOptionalInput(
        map['apiConsumerDataEncryptionKeyName'],
        pulumi.decodeString,
      ),
      apiConsumerDataLocation: pulumi.decodeOptionalInput(
        map['apiConsumerDataLocation'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizedNetwork: pulumi.decodeOptionalInput(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      billingType: pulumi.decodeEnumOptionalInput(
        map['billingType'],
        OrganizationBillingType.fromValue,
      ),
      controlPlaneEncryptionKeyName: pulumi.decodeOptionalInput(
        map['controlPlaneEncryptionKeyName'],
        pulumi.decodeString,
      ),
      customerName: pulumi.decodeOptionalInput(
        map['customerName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableVpcPeering: pulumi.decodeOptionalInput(
        map['disableVpcPeering'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      portalDisabled: pulumi.decodeOptionalInput(
        map['portalDisabled'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GoogleCloudApigeeV1Properties.fromMap,
      ),
      runtimeDatabaseEncryptionKeyName: pulumi.decodeOptionalInput(
        map['runtimeDatabaseEncryptionKeyName'],
        pulumi.decodeString,
      ),
      runtimeType_: pulumi.decodeEnumInput(
        map['runtimeType'],
        OrganizationRuntimeType.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        OrganizationType.fromValue,
      ),
    );
  }
}
