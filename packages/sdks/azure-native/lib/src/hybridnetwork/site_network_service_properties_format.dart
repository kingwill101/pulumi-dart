// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_resource_group_configuration.dart';
import 'referenced_resource.dart';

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
