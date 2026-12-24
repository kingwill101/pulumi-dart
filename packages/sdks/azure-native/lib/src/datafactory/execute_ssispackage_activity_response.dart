// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'integration_runtime_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'ssisexecution_credential_response.dart';
import 'ssisexecution_parameter_response.dart';
import 'ssislog_location_response.dart';
import 'ssispackage_location_response.dart';
import 'ssisproperty_override_response.dart';
import 'user_property_response.dart';

/// Execute SSIS package activity.
class const ExecuteSSISPackageActivityResponse({
  /// The integration runtime reference.
  required final pulumi.Input<IntegrationRuntimeReferenceResponse> connectVia,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// The environment path to execute the SSIS package. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? environmentPath,

  /// The package execution credential.
  final pulumi.Input<SSISExecutionCredentialResponse?>? executionCredential,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// SSIS package execution log location.
  final pulumi.Input<SSISLogLocationResponse?>? logLocation,

  /// The logging level of SSIS package execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? loggingLevel,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// The package level connection managers to execute the SSIS package.
  final pulumi.Input<Map<String, Map<String, SSISExecutionParameterResponse>>?>?
  packageConnectionManagers,

  /// SSIS package location.
  required final pulumi.Input<SSISPackageLocationResponse> packageLocation,

  /// The package level parameters to execute the SSIS package.
  final pulumi.Input<Map<String, SSISExecutionParameterResponse>?>?
  packageParameters,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// The project level connection managers to execute the SSIS package.
  final pulumi.Input<Map<String, Map<String, SSISExecutionParameterResponse>>?>?
  projectConnectionManagers,

  /// The project level parameters to execute the SSIS package.
  final pulumi.Input<Map<String, SSISExecutionParameterResponse>?>?
  projectParameters,

  /// The property overrides to execute the SSIS package.
  final pulumi.Input<Map<String, SSISPropertyOverrideResponse>?>?
  propertyOverrides,

  /// Specifies the runtime to execute SSIS package. The value should be "x86" or "x64". Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? runtime,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'ExecuteSSISPackage'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectVia':
          pulumi.Input.mapInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'environmentPath': ?environmentPath,
      'executionCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISExecutionCredentialResponse,
            Map<String, dynamic>
          >(executionCredential, (value) => value.toMap()),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logLocation':
          ?pulumi.Input.mapOptionalInputValue<
            SSISLogLocationResponse,
            Map<String, dynamic>
          >(logLocation, (value) => value.toMap()),
      'loggingLevel': ?loggingLevel,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'packageConnectionManagers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Map<String, SSISExecutionParameterResponse>>,
            Map<String, Map<String, Map<String, dynamic>>>
          >(
            packageConnectionManagers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Map<String, SSISExecutionParameterResponse>,
                  Map<String, Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeMapValues<
                        SSISExecutionParameterResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'packageLocation':
          pulumi.Input.mapInputValue<
            SSISPackageLocationResponse,
            Map<String, dynamic>
          >(packageLocation, (value) => value.toMap()),
      'packageParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISExecutionParameterResponse>,
            Map<String, Map<String, dynamic>>
          >(
            packageParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISExecutionParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'projectConnectionManagers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Map<String, SSISExecutionParameterResponse>>,
            Map<String, Map<String, Map<String, dynamic>>>
          >(
            projectConnectionManagers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Map<String, SSISExecutionParameterResponse>,
                  Map<String, Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeMapValues<
                        SSISExecutionParameterResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'projectParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISExecutionParameterResponse>,
            Map<String, Map<String, dynamic>>
          >(
            projectParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISExecutionParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'propertyOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISPropertyOverrideResponse>,
            Map<String, Map<String, dynamic>>
          >(
            propertyOverrides,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISPropertyOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtime': ?runtime,
      'state': ?state,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectVia: pulumi.decodeObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentPath: pulumi.decodeOptionalInput(
        map['environmentPath'],
        (value) => value,
      ),
      executionCredential: pulumi.decodeOptionalObjectInput(
        map['executionCredential'],
        SSISExecutionCredentialResponse.fromMap,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logLocation: pulumi.decodeOptionalObjectInput(
        map['logLocation'],
        SSISLogLocationResponse.fromMap,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      packageConnectionManagers: pulumi.decodeOptionalInput(
        map['packageConnectionManagers'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectMap(
            value,
            SSISExecutionParameterResponse.fromMap,
          ),
        ),
      ),
      packageLocation: pulumi.decodeObjectInput(
        map['packageLocation'],
        SSISPackageLocationResponse.fromMap,
      ),
      packageParameters: pulumi.decodeOptionalInput(
        map['packageParameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          SSISExecutionParameterResponse.fromMap,
        ),
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      projectConnectionManagers: pulumi.decodeOptionalInput(
        map['projectConnectionManagers'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectMap(
            value,
            SSISExecutionParameterResponse.fromMap,
          ),
        ),
      ),
      projectParameters: pulumi.decodeOptionalInput(
        map['projectParameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          SSISExecutionParameterResponse.fromMap,
        ),
      ),
      propertyOverrides: pulumi.decodeOptionalInput(
        map['propertyOverrides'],
        (value) =>
            pulumi.decodeObjectMap(value, SSISPropertyOverrideResponse.fromMap),
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}
