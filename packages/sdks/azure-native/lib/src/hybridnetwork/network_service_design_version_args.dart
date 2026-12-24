// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_service_design_version_properties_format.dart';

/// {@template pulumi_hybridnetwork_network_service_design_version_args_doc}
/// The set of arguments for NetworkServiceDesignVersion.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_service_design_version_args_doc}
class const NetworkServiceDesignVersionArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network service design group.
  required final pulumi.Input<String> networkServiceDesignGroupName,

  /// The name of the network service design version. The name should conform to the SemVer 2.0.0 specification: https://semver.org/spec/v2.0.0.html.
  final pulumi.Input<String?>? networkServiceDesignVersionName,

  /// network service design version properties.
  final pulumi.Input<NetworkServiceDesignVersionPropertiesFormat?>? properties,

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
      'networkServiceDesignGroupName': networkServiceDesignGroupName,
      'networkServiceDesignVersionName': ?networkServiceDesignVersionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkServiceDesignVersionPropertiesFormat,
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
      networkServiceDesignGroupName: pulumi.decodeInput(
        map['networkServiceDesignGroupName'],
        pulumi.decodeString,
      ),
      networkServiceDesignVersionName: pulumi.decodeOptionalInput(
        map['networkServiceDesignVersionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NetworkServiceDesignVersionPropertiesFormat.fromMap,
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
