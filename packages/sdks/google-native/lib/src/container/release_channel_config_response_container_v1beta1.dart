// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'available_version_response.dart';

/// ReleaseChannelConfig exposes configuration for a release channel.
class const ReleaseChannelConfigResponseContainerV1beta1({
  /// Deprecated. This field has been deprecated and replaced with the valid_versions field.
  required final pulumi.Input<List<AvailableVersionResponse>> availableVersions,

  /// The release channel this configuration applies to.
  required final pulumi.Input<String> channel,

  /// The default version for newly created clusters on the channel.
  required final pulumi.Input<String> defaultVersion,

  /// List of valid versions for the channel.
  required final pulumi.Input<List<String>> validVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableVersions':
          pulumi.Input.mapInputValue<
            List<AvailableVersionResponse>,
            List<Map<String, dynamic>>
          >(
            availableVersions,
            (value) =>
                pulumi.Input.encodeList<
                  AvailableVersionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'channel': channel,
      'defaultVersion': defaultVersion,
      'validVersions': validVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableVersions: pulumi.decodeInput(
        map['availableVersions'],
        (value) =>
            pulumi.decodeObjectList(value, AvailableVersionResponse.fromMap),
      ),
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      defaultVersion: pulumi.decodeInput(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      validVersions: pulumi.decodeInput(
        map['validVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
