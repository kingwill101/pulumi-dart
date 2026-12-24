// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_channel_properties.dart';

/// Email channel definition
class EmailChannel {
  /// The channel name
  /// Expected value is 'EmailChannel'.
  final pulumi.Input<String> channelName;

  /// Entity Tag of the resource
  final pulumi.Input<String?>? etag;

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location;

  /// The set of properties specific to email channel resource
  final pulumi.Input<EmailChannelProperties?>? properties;

  /// Creates a new [EmailChannel].
  /// [channelName] The channel name
  /// [etag] Entity Tag of the resource
  /// [location] Specifies the location of the resource.
  /// [properties] The set of properties specific to email channel resource
  new({
    required this.channelName,
    this.etag,
    pulumi.Input<String?>? location,
    this.properties,
  }) : location = location ?? pulumi.Input.fromValue('global');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'etag': ?etag,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EmailChannelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
        EmailChannelProperties.fromMap,
      ),
    );
  }
}
