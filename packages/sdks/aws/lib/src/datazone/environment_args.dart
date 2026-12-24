// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_timeouts.dart';
import 'environment_user_parameter.dart';

/// {@template pulumi_datazone_environment_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_datazone_environment_environment_args_doc}
class const EnvironmentArgs({
  /// The ID of the Amazon Web Services account where the environment exists
  final pulumi.Input<String?>? accountIdentifier,

  /// The Amazon Web Services region where the environment exists.
  final pulumi.Input<String?>? accountRegion,

  /// The blueprint with which the environment is created.
  final pulumi.Input<String?>? blueprintIdentifier,

  /// The description of the environment.
  final pulumi.Input<String?>? description,

  /// The ID of the domain where the environment exists.
  required final pulumi.Input<String> domainIdentifier,

  /// The business glossary terms that can be used in this environment.
  final pulumi.Input<List<String>?>? glossaryTerms,

  /// The name of the environment.
  final pulumi.Input<String?>? name,

  /// The ID of the profile with which the environment is created.
  required final pulumi.Input<String> profileIdentifier,

  /// The ID of the project where the environment exists.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> projectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<EnvironmentTimeouts?>? timeouts,

  /// The user parameters that are used in the environment.
  /// See User Parameters for more information.
  /// Changing these values recreates the resource.
  final pulumi.Input<List<EnvironmentUserParameter>?>? userParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIdentifier': ?accountIdentifier,
      'accountRegion': ?accountRegion,
      'blueprintIdentifier': ?blueprintIdentifier,
      'description': ?description,
      'domainIdentifier': domainIdentifier,
      'glossaryTerms': ?glossaryTerms,
      'name': ?name,
      'profileIdentifier': profileIdentifier,
      'projectIdentifier': projectIdentifier,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'userParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentUserParameter>,
            List<Map<String, dynamic>>
          >(
            userParameters,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentUserParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIdentifier: pulumi.decodeOptionalInput(
        map['accountIdentifier'],
        pulumi.decodeString,
      ),
      accountRegion: pulumi.decodeOptionalInput(
        map['accountRegion'],
        pulumi.decodeString,
      ),
      blueprintIdentifier: pulumi.decodeOptionalInput(
        map['blueprintIdentifier'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      profileIdentifier: pulumi.decodeInput(
        map['profileIdentifier'],
        pulumi.decodeString,
      ),
      projectIdentifier: pulumi.decodeInput(
        map['projectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EnvironmentTimeouts.fromMap,
      ),
      userParameters: pulumi.decodeOptionalInput(
        map['userParameters'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentUserParameter.fromMap),
      ),
    );
  }
}
