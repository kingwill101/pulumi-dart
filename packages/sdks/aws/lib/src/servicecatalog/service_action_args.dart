// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_action_definition.dart';

/// {@template pulumi_servicecatalog_service_action_service_action_args_doc}
/// The set of arguments for ServiceAction.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_service_action_service_action_args_doc}
class const ServiceActionArgs({
  /// Language code. Valid values are `en` (English), `jp` (Japanese), and `zh` (Chinese). Default is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Self-service action definition configuration block. Detailed below.
  required final pulumi.Input<ServiceActionDefinition> definition,

  /// Self-service action description.
  final pulumi.Input<String?>? description,

  /// Self-service action name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'definition':
          pulumi.Input.mapInputValue<
            ServiceActionDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ServiceActionDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
