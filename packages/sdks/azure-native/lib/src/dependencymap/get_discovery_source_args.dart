// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dependencymap_get_discovery_source_args_doc}
/// Arguments for getDiscoverySource.
/// {@endtemplate}
/// {@macro pulumi_dependencymap_get_discovery_source_args_doc}
class const GetDiscoverySourceArgs({
  /// Maps resource name
  required final pulumi.Input<String> mapName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// discovery source resource
  required final pulumi.Input<String> sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapName': mapName,
      'resourceGroupName': resourceGroupName,
      'sourceName': sourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
    );
  }
}
