// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_auto_scale_profile.dart';
import 'deployment_frontend_private.dart';
import 'deployment_frontend_public.dart';
import 'deployment_identity.dart';
import 'deployment_logging_storage_account.dart';
import 'deployment_network_interface.dart';
import 'deployment_web_application_firewall.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// An `autoScaleProfile` block as defined below.
  final pulumi.Input<List<DeploymentAutoScaleProfile>?>? autoScaleProfiles,

  /// Specify the automatic upgrade channel for the NGINX deployment. Defaults to `stable`. The possible values are `stable` and `preview`.
  final pulumi.Input<String?>? automaticUpgradeChannel,

  /// Specify the number of NGINX capacity units for this NGINX deployment.
  ///
  /// &gt; **Note:** For more information on NGINX capacity units, please refer to the [NGINX scaling guidance documentation](https://docs.nginx.com/nginxaas/azure/quickstart/scaling/)
  final pulumi.Input<int?>? capacity,

  /// The dataplane API endpoint of the NGINX Deployment.
  final pulumi.Input<String?>? dataplaneApiEndpoint,
  final pulumi.Input<bool?>? diagnoseSupportEnabled,

  /// Specify the preferred support contact email address for receiving alerts and notifications.
  final pulumi.Input<String?>? email,

  /// One or more `frontendPrivate` blocks as defined below.
  final pulumi.Input<List<DeploymentFrontendPrivate>?>? frontendPrivates,

  /// A `frontendPublic` block as defined below.
  final pulumi.Input<DeploymentFrontendPublic?>? frontendPublic,

  /// An `identity` block as defined below.
  final pulumi.Input<DeploymentIdentity?>? identity,

  /// The IP address of the NGINX Deployment.
  final pulumi.Input<String?>? ipAddress,

  /// The Azure Region where the NGINX Deployment should exist. Changing this forces a new NGINX Deployment to be created.
  final pulumi.Input<String?>? location,
  final pulumi.Input<List<DeploymentLoggingStorageAccount>?>?
  loggingStorageAccounts,
  final pulumi.Input<String?>? managedResourceGroup,

  /// The name which should be used for this NGINX Deployment. Changing this forces a new NGINX Deployment to be created.
  final pulumi.Input<String?>? name,

  /// One or more `networkInterface` blocks as defined below.
  final pulumi.Input<List<DeploymentNetworkInterface>?>? networkInterfaces,

  /// The version of the NGINX Deployment.
  final pulumi.Input<String?>? nginxVersion,

  /// The name of the Resource Group where the NGINX Deployment should exist. Changing this forces a new NGINX Deployment to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies the NGINX Deployment SKU.
  ///
  /// &gt; **Note:** For a list of available SKUs, please reference the [NGINXaaS for Azure documentation](https://docs.nginx.com/nginxaas/azure/billing/overview)
  ///
  /// &gt; **Note:** If you are setting the `sku` to `basic_Monthly`, you cannot specify a `capacity` or `autoScaleProfile`; basic plans do not support scaling. Other `sku`s require either `capacity` or `autoScaleProfile`. If you're using `basic_Monthly` with deployments created before v4.0, you may need to use Terraform's `ignoreChanges` functionality to ignore changes to the `capacity` field.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags which should be assigned to the NGINX Deployment.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `webApplicationFirewall` blocks as defined below.
  final pulumi.Input<DeploymentWebApplicationFirewall?>? webApplicationFirewall,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScaleProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentAutoScaleProfile>,
            List<Map<String, dynamic>>
          >(
            autoScaleProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentAutoScaleProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'automaticUpgradeChannel': ?automaticUpgradeChannel,
      'capacity': ?capacity,
      'dataplaneApiEndpoint': ?dataplaneApiEndpoint,
      'diagnoseSupportEnabled': ?diagnoseSupportEnabled,
      'email': ?email,
      'frontendPrivates':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentFrontendPrivate>,
            List<Map<String, dynamic>>
          >(
            frontendPrivates,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentFrontendPrivate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendPublic':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentFrontendPublic,
            Map<String, dynamic>
          >(frontendPublic, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ipAddress': ?ipAddress,
      'location': ?location,
      'loggingStorageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentLoggingStorageAccount>,
            List<Map<String, dynamic>>
          >(
            loggingStorageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentLoggingStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedResourceGroup': ?managedResourceGroup,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nginxVersion': ?nginxVersion,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
      'webApplicationFirewall':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentWebApplicationFirewall,
            Map<String, dynamic>
          >(webApplicationFirewall, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScaleProfiles: pulumi.decodeOptionalInput(
        map['autoScaleProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentAutoScaleProfile.fromMap),
      ),
      automaticUpgradeChannel: pulumi.decodeOptionalInput(
        map['automaticUpgradeChannel'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      dataplaneApiEndpoint: pulumi.decodeOptionalInput(
        map['dataplaneApiEndpoint'],
        pulumi.decodeString,
      ),
      diagnoseSupportEnabled: pulumi.decodeOptionalInput(
        map['diagnoseSupportEnabled'],
        pulumi.decodeBool,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      frontendPrivates: pulumi.decodeOptionalInput(
        map['frontendPrivates'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentFrontendPrivate.fromMap),
      ),
      frontendPublic: pulumi.decodeOptionalObjectInput(
        map['frontendPublic'],
        DeploymentFrontendPublic.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DeploymentIdentity.fromMap,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      loggingStorageAccounts: pulumi.decodeOptionalInput(
        map['loggingStorageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentLoggingStorageAccount.fromMap,
        ),
      ),
      managedResourceGroup: pulumi.decodeOptionalInput(
        map['managedResourceGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentNetworkInterface.fromMap),
      ),
      nginxVersion: pulumi.decodeOptionalInput(
        map['nginxVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webApplicationFirewall: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewall'],
        DeploymentWebApplicationFirewall.fromMap,
      ),
    );
  }
}
