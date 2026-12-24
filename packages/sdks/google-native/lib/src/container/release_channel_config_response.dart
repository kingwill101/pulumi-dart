// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ReleaseChannelConfig exposes configuration for a release channel.
class const ReleaseChannelConfigResponse({
  /// The release channel this configuration applies to.
  required final pulumi.Input<String> channel,

  /// The default version for newly created clusters on the channel.
  required final pulumi.Input<String> defaultVersion,

  /// List of valid versions for the channel.
  required final pulumi.Input<List<String>> validVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'defaultVersion': defaultVersion,
      'validVersions': validVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
