// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relay_authentication.dart';

/// {@template pulumi_mailmanager_relay_relay_args_doc}
/// The set of arguments for Relay.
/// {@endtemplate}
/// {@macro pulumi_mailmanager_relay_relay_args_doc}
class const RelayArgs({
  /// Authentication configuration for the relay. See `authentication` Block.
  final pulumi.Input<RelayAuthentication?>? authentication,

  /// Name of the relay.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Hostname of the SMTP server.
  required final pulumi.Input<String> serverName,

  /// Port of the SMTP server.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> serverPort,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            RelayAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'serverName': serverName,
      'serverPort': serverPort,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        RelayAuthentication.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      serverPort: pulumi.decodeInput(map['serverPort'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
