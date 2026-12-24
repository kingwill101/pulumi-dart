// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tracking_data_store.dart';

/// {@template pulumi_integrationspaces_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_application_args_doc}
class const ApplicationArgs({
  /// The name of the Application
  final pulumi.Input<String?>? applicationName,

  /// The description of the resource.
  final pulumi.Input<String?>? description,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the space
  required final pulumi.Input<String> spaceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The tracking data stores.
  final pulumi.Input<Map<String, TrackingDataStore>?>? trackingDataStores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'description': ?description,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'spaceName': spaceName,
      'tags': ?tags,
      'trackingDataStores':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TrackingDataStore>,
            Map<String, Map<String, dynamic>>
          >(
            trackingDataStores,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TrackingDataStore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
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
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackingDataStores: pulumi.decodeOptionalInput(
        map['trackingDataStores'],
        (value) => pulumi.decodeObjectMap(value, TrackingDataStore.fromMap),
      ),
    );
  }
}
