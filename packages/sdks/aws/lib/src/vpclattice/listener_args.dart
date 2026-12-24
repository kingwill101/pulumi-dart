// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action.dart';

/// {@template pulumi_vpclattice_listener_listener_args_doc}
/// The set of arguments for Listener.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_listener_listener_args_doc}
class const ListenerArgs({
  /// Default action block for the default listener rule. Default action blocks are defined below.
  required final pulumi.Input<ListenerDefaultAction> defaultAction,

  /// Name of the listener. A listener name must be unique within a service. Valid characters are a-z, 0-9, and hyphens (-). You can't use a hyphen as the first or last character, or immediately after another hyphen.
  final pulumi.Input<String?>? name,

  /// Listener port. You can specify a value from 1 to 65535. If `port` is not specified and `protocol` is HTTP, the value will default to 80. If `port` is not specified and `protocol` is HTTPS, the value will default to 443.
  final pulumi.Input<int?>? port,

  /// Protocol for the listener. Supported values are `HTTP`, `HTTPS` or `TLS_PASSTHROUGH`
  required final pulumi.Input<String> protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the VPC Lattice service. You must include either the `serviceArn` or `serviceIdentifier` arguments.
  final pulumi.Input<String?>? serviceArn,

  /// ID of the VPC Lattice service. You must include either the `serviceArn` or `serviceIdentifier` arguments.
  /// &gt; **NOTE:** You must specify one of the following arguments: `serviceArn` or `serviceIdentifier`.
  final pulumi.Input<String?>? serviceIdentifier,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction':
          pulumi.Input.mapInputValue<
            ListenerDefaultAction,
            Map<String, dynamic>
          >(defaultAction, (value) => value.toMap()),
      'name': ?name,
      'port': ?port,
      'protocol': protocol,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'serviceIdentifier': ?serviceIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeObjectInput(
        map['defaultAction'],
        ListenerDefaultAction.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      serviceIdentifier: pulumi.decodeOptionalInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
