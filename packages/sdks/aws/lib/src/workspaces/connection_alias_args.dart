// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_alias_timeouts.dart';

/// {@template pulumi_workspaces_connection_alias_connection_alias_args_doc}
/// The set of arguments for ConnectionAlias.
/// {@endtemplate}
/// {@macro pulumi_workspaces_connection_alias_connection_alias_args_doc}
class const ConnectionAliasArgs({
  /// Connection string specified for the connection alias. Must be in the form of a fully qualified domain name (FQDN), such as www.example.com.
  required final pulumi.Input<String> connectionString,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the WorkSpaces Connection Alias. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ConnectionAliasTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAliasTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ConnectionAliasTimeouts.fromMap,
      ),
    );
  }
}
