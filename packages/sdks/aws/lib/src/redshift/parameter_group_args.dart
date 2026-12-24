// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_group_parameter.dart';

/// {@template pulumi_redshift_parameter_group_parameter_group_args_doc}
/// The set of arguments for ParameterGroup.
/// {@endtemplate}
/// {@macro pulumi_redshift_parameter_group_parameter_group_args_doc}
class ParameterGroupArgs {
  /// The description of the Redshift parameter group. Defaults to "Managed by Pulumi".
  final pulumi.Input<String?>? description;

  /// The family of the Redshift parameter group.
  final pulumi.Input<String> family;

  /// The name of the Redshift parameter.
  final pulumi.Input<String?>? name;

  /// A list of Redshift parameters to apply.
  final pulumi.Input<List<ParameterGroupParameter>?>? parameters;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// You can read more about the parameters that Redshift supports in the [documentation](http://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [ParameterGroupArgs].
  /// [description] The description of the Redshift parameter group. Defaults to "Managed by Pulumi".
  /// [family] The family of the Redshift parameter group.
  /// [name] The name of the Redshift parameter.
  /// [parameters] A list of Redshift parameters to apply.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [tags] A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  new({
    pulumi.Input<String?>? description,
    required this.family,
    this.name,
    this.parameters,
    this.region,
    this.tags,
  }) : description = description ?? pulumi.Input.fromValue('Managed by Pulumi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'family': family,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterGroupParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterGroupParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterGroupParameter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
