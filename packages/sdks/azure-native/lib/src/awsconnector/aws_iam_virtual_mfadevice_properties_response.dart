// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Definition of awsIamVirtualMFADevice
class const AwsIamVirtualMFADevicePropertiesResponse({
  /// Property path
  final pulumi.Input<String?>? path,

  /// Property serialNumber
  final pulumi.Input<String?>? serialNumber,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,

  /// Property users
  final pulumi.Input<List<String>?>? users,

  /// Property virtualMfaDeviceName
  final pulumi.Input<String?>? virtualMfaDeviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'serialNumber': ?serialNumber,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'users': ?users,
      'virtualMfaDeviceName': ?virtualMfaDeviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualMfaDeviceName: pulumi.decodeOptionalInput(
        map['virtualMfaDeviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
