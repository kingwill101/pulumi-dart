// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_target.dart';
import 'scope_timeouts.dart';

/// {@template pulumi_networkflowmonitor_scope_scope_args_doc}
/// The set of arguments for Scope.
/// {@endtemplate}
/// {@macro pulumi_networkflowmonitor_scope_scope_args_doc}
class const ScopeArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Targets to define the scope to be monitored. A target is an array of target resources, which are currently Region-account pairs.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<ScopeTarget>> targets,
  final pulumi.Input<ScopeTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'targets':
          pulumi.Input.mapInputValue<
            List<ScopeTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<ScopeTarget, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, ScopeTarget.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ScopeTimeouts.fromMap,
      ),
    );
  }
}
