// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_routing_config.dart';

/// {@template pulumi_lambda_alias_alias_args_doc}
/// The set of arguments for Alias.
/// {@endtemplate}
/// {@macro pulumi_lambda_alias_alias_args_doc}
class const AliasArgs({
  /// Description of the alias.
  final pulumi.Input<String?>? description,

  /// Name or ARN of the Lambda function.
  required final pulumi.Input<String> functionName,

  /// Lambda function version for which you are creating the alias. Pattern: `(\$LATEST|[0-9]+)`.
  required final pulumi.Input<String> functionVersion,

  /// Name for the alias. Pattern: `(?!^[0-9]+$)([a-zA-Z0-9-_]+)`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Lambda alias' route configuration settings. See below.
  final pulumi.Input<AliasRoutingConfig?>? routingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'functionName': functionName,
      'functionVersion': functionVersion,
      'name': ?name,
      'region': ?region,
      'routingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AliasRoutingConfig,
            Map<String, dynamic>
          >(routingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionVersion: pulumi.decodeInput(
        map['functionVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingConfig: pulumi.decodeOptionalObjectInput(
        map['routingConfig'],
        AliasRoutingConfig.fromMap,
      ),
    );
  }
}
