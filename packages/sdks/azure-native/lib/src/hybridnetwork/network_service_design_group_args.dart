// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_service_design_group_properties_format.dart';

/// {@template pulumi_hybridnetwork_network_service_design_group_args_doc}
/// The set of arguments for NetworkServiceDesignGroup.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_service_design_group_args_doc}
class const NetworkServiceDesignGroupArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network service design group.
  final pulumi.Input<String?>? networkServiceDesignGroupName,

  /// network service design group properties.
  final pulumi.Input<NetworkServiceDesignGroupPropertiesFormat?>? properties,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkServiceDesignGroupName': ?networkServiceDesignGroupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkServiceDesignGroupPropertiesFormat,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkServiceDesignGroupName: pulumi.decodeOptionalInput(
        map['networkServiceDesignGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NetworkServiceDesignGroupPropertiesFormat.fromMap,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
