// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_frontdoor_network_experiment_profile_args_doc}
/// The set of arguments for NetworkExperimentProfile.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_network_experiment_profile_args_doc}
class const NetworkExperimentProfileArgs({
  /// The state of the Experiment
  final pulumi.Input<dynamic>? enabledState,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The Profile identifier associated with the Tenant and Partner
  final pulumi.Input<String?>? profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledState': ?enabledState,
      'location': ?location,
      'profileName': ?profileName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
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
