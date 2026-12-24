// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_lockdowns_result_configuration.dart';

class const GetZoneLockdownsResult({
  /// A list of IP addresses or CIDR ranges that will be allowed to access the URLs specified in the Zone Lockdown rule. You can include any number of `ip` or `ipRange` configurations.
  required final pulumi.Input<List<GetZoneLockdownsResultConfiguration>>
  configurations,

  /// The timestamp of when the rule was created.
  required final pulumi.Input<String> createdOn,

  /// An informative summary of the rule.
  required final pulumi.Input<String> description,

  /// The unique identifier of the Zone Lockdown rule.
  required final pulumi.Input<String> id,

  /// The timestamp of when the rule was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// When true, indicates that the rule is currently paused.
  required final pulumi.Input<bool> paused,

  /// The URLs to include in the rule definition. You can use wildcards. Each entered URL will be escaped before use, which means you can only use simple wildcard patterns.
  required final pulumi.Input<List<String>> urls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurations':
          pulumi.Input.mapInputValue<
            List<GetZoneLockdownsResultConfiguration>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetZoneLockdownsResultConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'modifiedOn': modifiedOn,
      'paused': paused,
      'urls': urls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurations: pulumi.decodeInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZoneLockdownsResultConfiguration.fromMap,
        ),
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      urls: pulumi.decodeInput(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
