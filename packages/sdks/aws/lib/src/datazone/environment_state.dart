// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_last_deployment.dart';
import 'environment_provisioned_resource.dart';
import 'environment_timeouts.dart';
import 'environment_user_parameter.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// The ID of the Amazon Web Services account where the environment exists
  final pulumi.Input<String?>? accountIdentifier,

  /// The Amazon Web Services region where the environment exists.
  final pulumi.Input<String?>? accountRegion,

  /// The blueprint with which the environment is created.
  final pulumi.Input<String?>? blueprintIdentifier,

  /// The time the environment was created.
  final pulumi.Input<String?>? createdAt,

  /// The user who created the environment.
  final pulumi.Input<String?>? createdBy,

  /// The description of the environment.
  final pulumi.Input<String?>? description,

  /// The ID of the domain where the environment exists.
  final pulumi.Input<String?>? domainIdentifier,

  /// The business glossary terms that can be used in this environment.
  final pulumi.Input<List<String>?>? glossaryTerms,

  /// The details of the last deployment of the environment.
  final pulumi.Input<List<EnvironmentLastDeployment>?>? lastDeployments,

  /// The name of the environment.
  final pulumi.Input<String?>? name,

  /// The ID of the profile with which the environment is created.
  final pulumi.Input<String?>? profileIdentifier,

  /// The ID of the project where the environment exists.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? projectIdentifier,

  /// The provider of the environment.
  final pulumi.Input<String?>? providerEnvironment,
  final pulumi.Input<List<EnvironmentProvisionedResource>?>?
  provisionedResources,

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
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'domainIdentifier': ?domainIdentifier,
      'glossaryTerms': ?glossaryTerms,
      'lastDeployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentLastDeployment>,
            List<Map<String, dynamic>>
          >(
            lastDeployments,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentLastDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'profileIdentifier': ?profileIdentifier,
      'projectIdentifier': ?projectIdentifier,
      'providerEnvironment': ?providerEnvironment,
      'provisionedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentProvisionedResource>,
            List<Map<String, dynamic>>
          >(
            provisionedResources,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentProvisionedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastDeployments: pulumi.decodeOptionalInput(
        map['lastDeployments'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentLastDeployment.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      profileIdentifier: pulumi.decodeOptionalInput(
        map['profileIdentifier'],
        pulumi.decodeString,
      ),
      projectIdentifier: pulumi.decodeOptionalInput(
        map['projectIdentifier'],
        pulumi.decodeString,
      ),
      providerEnvironment: pulumi.decodeOptionalInput(
        map['providerEnvironment'],
        pulumi.decodeString,
      ),
      provisionedResources: pulumi.decodeOptionalInput(
        map['provisionedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentProvisionedResource.fromMap,
        ),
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
