// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_frontends_interface_args_doc}
/// The set of arguments for FrontendsInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_frontends_interface_args_doc}
class const FrontendsInterfaceArgs({
  /// Frontends
  final pulumi.Input<String?>? frontendName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontendName': ?frontendName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'trafficControllerName': trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontendName: pulumi.decodeOptionalInput(
        map['frontendName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      trafficControllerName: pulumi.decodeInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
    );
  }
}
