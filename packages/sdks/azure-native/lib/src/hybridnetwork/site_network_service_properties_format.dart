import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_resource_group_configuration.dart';
import 'open_deployment_resource_reference.dart';
import 'referenced_resource.dart';
import 'secret_deployment_resource_reference.dart';

/// Site network service properties.
class const SiteNetworkServicePropertiesFormat({
  /// The goal state of the site network service resource. This has references to the configuration group value objects that describe the desired state of the site network service.
  final pulumi.Input<Map<String, ReferencedResource>?>?
  desiredStateConfigurationGroupValueReferences,

  /// Managed resource group configuration.
  final pulumi.Input<ManagedResourceGroupConfiguration?>?
  managedResourceGroupConfiguration,

  /// The network service design version resource reference.
  final pulumi.Input<dynamic>? networkServiceDesignVersionResourceReference,

  /// The site details
  final pulumi.Input<ReferencedResource?>? siteReference,
}) {
  /// Typed view of [networkServiceDesignVersionResourceReference].
  pulumi.Output<
    SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion?
  >?
  get networkServiceDesignVersionResourceReferenceValue =>
      switch (networkServiceDesignVersionResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredStateConfigurationGroupValueReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReferencedResource>,
            Map<String, Map<String, dynamic>>
          >(
            desiredStateConfigurationGroupValueReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReferencedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'networkServiceDesignVersionResourceReference':
          ?networkServiceDesignVersionResourceReference,
      'siteReference':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResource,
            Map<String, dynamic>
          >(siteReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredStateConfigurationGroupValueReferences: pulumi.decodeOptionalInput(
        map['desiredStateConfigurationGroupValueReferences'],
        (value) => pulumi.decodeObjectMap(value, ReferencedResource.fromMap),
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfiguration.fromMap,
      ),
      networkServiceDesignVersionResourceReference: pulumi.decodeOptionalInput(
        map['networkServiceDesignVersionResourceReference'],
        (value) => value,
      ),
      siteReference: pulumi.decodeOptionalObjectInput(
        map['siteReference'],
        ReferencedResource.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReference item =>
      SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
        item,
      ),
    SecretDeploymentResourceReference item =>
      SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
        OpenDeploymentResourceReference.fromMap(map),
      ),
    'Secret' =>
      SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
        SecretDeploymentResourceReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion discriminator',
    ),
  };
}

final class const SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
  final OpenDeploymentResourceReference value,
) extends
    SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
  final SecretDeploymentResourceReference value,
) extends
    SiteNetworkServicePropertiesFormatNetworkServiceDesignVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
