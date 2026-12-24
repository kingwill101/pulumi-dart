import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_resource_group_configuration_response.dart';
import 'open_deployment_resource_reference_response.dart';
import 'referenced_resource_response.dart';
import 'secret_deployment_resource_reference_response.dart';

/// Site network service properties.
class const SiteNetworkServicePropertiesFormatResponse({
  /// The goal state of the site network service resource. This has references to the configuration group value objects that describe the desired state of the site network service.
  final pulumi.Input<Map<String, ReferencedResourceResponse>?>?
  desiredStateConfigurationGroupValueReferences,

  /// The last state of the site network service resource.
  required final pulumi.Input<Map<String, ReferencedResourceResponse>>
  lastStateConfigurationGroupValueReferences,

  /// The network service design version for the site network service.
  required final pulumi.Input<String> lastStateNetworkServiceDesignVersionName,

  /// Managed resource group configuration.
  final pulumi.Input<ManagedResourceGroupConfigurationResponse?>?
  managedResourceGroupConfiguration,

  /// The network service design group name for the site network service.
  required final pulumi.Input<String> networkServiceDesignGroupName,

  /// The network service design version for the site network service.
  required final pulumi.Input<String> networkServiceDesignVersionName,

  /// The location of the network service design offering.
  required final pulumi.Input<String>
  networkServiceDesignVersionOfferingLocation,

  /// The network service design version resource reference.
  final pulumi.Input<dynamic>? networkServiceDesignVersionResourceReference,

  /// The provisioning state of the site network service resource.
  required final pulumi.Input<String> provisioningState,

  /// The publisher name for the site network service.
  required final pulumi.Input<String> publisherName,

  /// The scope of the publisher.
  required final pulumi.Input<String> publisherScope,

  /// The site details
  final pulumi.Input<ReferencedResourceResponse?>? siteReference,
}) {
  /// Typed view of [networkServiceDesignVersionResourceReference].
  pulumi.Output<
    SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion?
  >?
  get networkServiceDesignVersionResourceReferenceValue =>
      switch (networkServiceDesignVersionResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredStateConfigurationGroupValueReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReferencedResourceResponse>,
            Map<String, Map<String, dynamic>>
          >(
            desiredStateConfigurationGroupValueReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastStateConfigurationGroupValueReferences':
          pulumi.Input.mapInputValue<
            Map<String, ReferencedResourceResponse>,
            Map<String, Map<String, dynamic>>
          >(
            lastStateConfigurationGroupValueReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastStateNetworkServiceDesignVersionName':
          lastStateNetworkServiceDesignVersionName,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfigurationResponse,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'networkServiceDesignGroupName': networkServiceDesignGroupName,
      'networkServiceDesignVersionName': networkServiceDesignVersionName,
      'networkServiceDesignVersionOfferingLocation':
          networkServiceDesignVersionOfferingLocation,
      'networkServiceDesignVersionResourceReference':
          ?networkServiceDesignVersionResourceReference,
      'provisioningState': provisioningState,
      'publisherName': publisherName,
      'publisherScope': publisherScope,
      'siteReference':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(siteReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredStateConfigurationGroupValueReferences: pulumi.decodeOptionalInput(
        map['desiredStateConfigurationGroupValueReferences'],
        (value) =>
            pulumi.decodeObjectMap(value, ReferencedResourceResponse.fromMap),
      ),
      lastStateConfigurationGroupValueReferences: pulumi.decodeInput(
        map['lastStateConfigurationGroupValueReferences'],
        (value) =>
            pulumi.decodeObjectMap(value, ReferencedResourceResponse.fromMap),
      ),
      lastStateNetworkServiceDesignVersionName: pulumi.decodeInput(
        map['lastStateNetworkServiceDesignVersionName'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfigurationResponse.fromMap,
      ),
      networkServiceDesignGroupName: pulumi.decodeInput(
        map['networkServiceDesignGroupName'],
        pulumi.decodeString,
      ),
      networkServiceDesignVersionName: pulumi.decodeInput(
        map['networkServiceDesignVersionName'],
        pulumi.decodeString,
      ),
      networkServiceDesignVersionOfferingLocation: pulumi.decodeInput(
        map['networkServiceDesignVersionOfferingLocation'],
        pulumi.decodeString,
      ),
      networkServiceDesignVersionResourceReference: pulumi.decodeOptionalInput(
        map['networkServiceDesignVersionResourceReference'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      publisherScope: pulumi.decodeInput(
        map['publisherScope'],
        pulumi.decodeString,
      ),
      siteReference: pulumi.decodeOptionalObjectInput(
        map['siteReference'],
        ReferencedResourceResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReferenceResponse item =>
      SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
        item,
      ),
    SecretDeploymentResourceReferenceResponse item =>
      SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
        OpenDeploymentResourceReferenceResponse.fromMap(map),
      ),
    'Secret' =>
      SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
        SecretDeploymentResourceReferenceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion discriminator',
    ),
  };
}

final class const SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
  final OpenDeploymentResourceReferenceResponse value,
) extends
    SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
  final SecretDeploymentResourceReferenceResponse value,
) extends
    SiteNetworkServicePropertiesFormatResponseNetworkServiceDesignVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
