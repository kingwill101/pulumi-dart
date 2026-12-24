// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transit_option.dart';

/// {@template pulumi_mission_transit_hub_args_doc}
/// The set of arguments for TransitHub.
/// {@endtemplate}
/// {@macro pulumi_mission_transit_hub_args_doc}
class const TransitHubArgs({
  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The state of the transitHub.
  final pulumi.Input<dynamic>? state,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the TransitHub Resource
  final pulumi.Input<String?>? transitHubName,

  /// The TransitOption of the transitHub.
  final pulumi.Input<TransitOption?>? transitOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityName': communityName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'tags': ?tags,
      'transitHubName': ?transitHubName,
      'transitOption':
          ?pulumi.Input.mapOptionalInputValue<
            TransitOption,
            Map<String, dynamic>
          >(transitOption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityName: pulumi.decodeInput(
        map['communityName'],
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
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitHubName: pulumi.decodeOptionalInput(
        map['transitHubName'],
        pulumi.decodeString,
      ),
      transitOption: pulumi.decodeOptionalObjectInput(
        map['transitOption'],
        TransitOption.fromMap,
      ),
    );
  }
}
