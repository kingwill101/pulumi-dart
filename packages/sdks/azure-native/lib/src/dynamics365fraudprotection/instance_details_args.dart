// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dfpinstance_administrators.dart';

/// {@template pulumi_dynamics365fraudprotection_instance_details_args_doc}
/// The set of arguments for InstanceDetails.
/// {@endtemplate}
/// {@macro pulumi_dynamics365fraudprotection_instance_details_args_doc}
class const InstanceDetailsArgs({
  /// A collection of DFP instance administrators
  final pulumi.Input<DFPInstanceAdministrators?>? administration,

  /// The name of the DFP instances. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? instanceName,

  /// Location of the DFP resource.
  final pulumi.Input<String?>? location,

  /// The name of the Azure Resource group of which a given DFP instance is part. This name must be at least 1 character in length, and no more than 90.
  required final pulumi.Input<String> resourceGroupName,

  /// Key-value pairs of additional resource provisioning properties.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administration':
          ?pulumi.Input.mapOptionalInputValue<
            DFPInstanceAdministrators,
            Map<String, dynamic>
          >(administration, (value) => value.toMap()),
      'instanceName': ?instanceName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administration: pulumi.decodeOptionalObjectInput(
        map['administration'],
        DFPInstanceAdministrators.fromMap,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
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
    );
  }
}
