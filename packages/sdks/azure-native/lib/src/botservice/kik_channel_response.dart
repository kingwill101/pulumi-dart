// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kik_channel_properties_response.dart';

/// Kik channel definition
class KikChannelResponse {
  /// The channel name
  /// Expected value is 'KikChannel'.
  final pulumi.Input<String> channelName;

  /// Entity Tag of the resource
  final pulumi.Input<String?>? etag;

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location;

  /// The set of properties specific to Kik channel resource
  final pulumi.Input<KikChannelPropertiesResponse?>? properties;

  /// Provisioning state of the resource
  final pulumi.Input<String> provisioningState;

  /// Creates a new [KikChannelResponse].
  /// [channelName] The channel name
  /// [etag] Entity Tag of the resource
  /// [location] Specifies the location of the resource.
  /// [properties] The set of properties specific to Kik channel resource
  /// [provisioningState] Provisioning state of the resource
  new({
    required this.channelName,
    this.etag,
    pulumi.Input<String?>? location,
    this.properties,
    required this.provisioningState,
  }) : location = location ?? pulumi.Input.fromValue('global');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'etag': ?etag,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            KikChannelPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeInput(map['channelName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        KikChannelPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
