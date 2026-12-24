// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getChannel.
class const GetChannelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The functions to be enabled for the channel
  final List<String>? channelFunctions,

  /// The channel type
  final String? channelType,

  /// The channel credentials
  final Map<String, String>? credentials,

  /// The ID of the resource
  final String? id,

  /// The name of the resource
  final String? name,

  /// The fully qualified type of the resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'channelFunctions': ?channelFunctions,
      'channelType': ?channelType,
      'credentials': ?credentials,
      'id': ?id,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      channelFunctions: pulumi.decodeOptional(
        map['channelFunctions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      channelType: pulumi.decodeOptional(
        map['channelType'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptional(
        map['credentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
