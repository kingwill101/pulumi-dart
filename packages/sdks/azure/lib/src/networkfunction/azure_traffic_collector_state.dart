// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AzureTrafficCollector resources.
class const AzureTrafficCollectorState({
  /// The list of Resource IDs of collector policies.
  final pulumi.Input<List<String>?>? collectorPolicyIds,

  /// Specifies the Azure Region where the Network Function Azure Traffic Collector should exist. Changing this forces a new Network Function Azure Traffic Collector to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Network Function Azure Traffic Collector. Changing this forces a new Network Function Azure Traffic Collector to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Network Function Azure Traffic Collector should exist. Changing this forces a new Network Function Azure Traffic Collector to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Network Function Azure Traffic Collector.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Resource ID of virtual hub.
  final pulumi.Input<List<String>?>? virtualHubIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorPolicyIds': ?collectorPolicyIds,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualHubIds': ?virtualHubIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorPolicyIds: pulumi.decodeOptionalInput(
        map['collectorPolicyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubIds: pulumi.decodeOptionalInput(
        map['virtualHubIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
