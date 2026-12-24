// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SearchAssistant definition
class SearchAssistant {
  /// The channel name
  /// Expected value is 'SearchAssistant'.
  final pulumi.Input<String> channelName;

  /// Entity Tag of the resource
  final pulumi.Input<String?>? etag;

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location;

  /// Creates a new [SearchAssistant].
  /// [channelName] The channel name
  /// [etag] Entity Tag of the resource
  /// [location] Specifies the location of the resource.
  new({required this.channelName, this.etag, pulumi.Input<String?>? location})
    : location = location ?? pulumi.Input.fromValue('global');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'etag': ?etag,
      'location': ?location,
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
    );
  }
}
