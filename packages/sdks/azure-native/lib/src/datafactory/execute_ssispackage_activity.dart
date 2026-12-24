// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'integration_runtime_reference.dart';
import 'linked_service_reference.dart';
import 'ssisexecution_credential.dart';
import 'ssisexecution_parameter.dart';
import 'ssislog_location.dart';
import 'ssispackage_location.dart';
import 'ssisproperty_override.dart';
import 'user_property.dart';

/// Execute SSIS package activity.
class const ExecuteSSISPackageActivity({
  /// The integration runtime reference.
  required final pulumi.Input<IntegrationRuntimeReference> connectVia,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// The environment path to execute the SSIS package. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? environmentPath,

  /// The package execution credential.
  final pulumi.Input<SSISExecutionCredential?>? executionCredential,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// SSIS package execution log location.
  final pulumi.Input<SSISLogLocation?>? logLocation,

  /// The logging level of SSIS package execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? loggingLevel,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// The package level connection managers to execute the SSIS package.
  final pulumi.Input<Map<String, Map<String, SSISExecutionParameter>>?>?
  packageConnectionManagers,

  /// SSIS package location.
  required final pulumi.Input<SSISPackageLocation> packageLocation,

  /// The package level parameters to execute the SSIS package.
  final pulumi.Input<Map<String, SSISExecutionParameter>?>? packageParameters,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// The project level connection managers to execute the SSIS package.
  final pulumi.Input<Map<String, Map<String, SSISExecutionParameter>>?>?
  projectConnectionManagers,

  /// The project level parameters to execute the SSIS package.
  final pulumi.Input<Map<String, SSISExecutionParameter>?>? projectParameters,

  /// The property overrides to execute the SSIS package.
  final pulumi.Input<Map<String, SSISPropertyOverride>?>? propertyOverrides,

  /// Specifies the runtime to execute SSIS package. The value should be "x86" or "x64". Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? runtime,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'ExecuteSSISPackage'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectVia':
          pulumi.Input.mapInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'environmentPath': ?environmentPath,
      'executionCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISExecutionCredential,
            Map<String, dynamic>
          >(executionCredential, (value) => value.toMap()),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logLocation':
          ?pulumi.Input.mapOptionalInputValue<
            SSISLogLocation,
            Map<String, dynamic>
          >(logLocation, (value) => value.toMap()),
      'loggingLevel': ?loggingLevel,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'packageConnectionManagers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Map<String, SSISExecutionParameter>>,
            Map<String, Map<String, Map<String, dynamic>>>
          >(
            packageConnectionManagers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Map<String, SSISExecutionParameter>,
                  Map<String, Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeMapValues<
                        SSISExecutionParameter,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'packageLocation':
          pulumi.Input.mapInputValue<SSISPackageLocation, Map<String, dynamic>>(
            packageLocation,
            (value) => value.toMap(),
          ),
      'packageParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISExecutionParameter>,
            Map<String, Map<String, dynamic>>
          >(
            packageParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISExecutionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'projectConnectionManagers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Map<String, SSISExecutionParameter>>,
            Map<String, Map<String, Map<String, dynamic>>>
          >(
            projectConnectionManagers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Map<String, SSISExecutionParameter>,
                  Map<String, Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeMapValues<
                        SSISExecutionParameter,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'projectParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISExecutionParameter>,
            Map<String, Map<String, dynamic>>
          >(
            projectParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISExecutionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'propertyOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SSISPropertyOverride>,
            Map<String, Map<String, dynamic>>
          >(
            propertyOverrides,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SSISPropertyOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtime': ?runtime,
      'state': ?state,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectVia: pulumi.decodeObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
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
        SSISExecutionCredential.fromMap,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      logLocation: pulumi.decodeOptionalObjectInput(
        map['logLocation'],
        SSISLogLocation.fromMap,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      packageConnectionManagers: pulumi.decodeOptionalInput(
        map['packageConnectionManagers'],
        (value) => pulumi.decodeMap(
          value,
          (value) =>
              pulumi.decodeObjectMap(value, SSISExecutionParameter.fromMap),
        ),
      ),
      packageLocation: pulumi.decodeObjectInput(
        map['packageLocation'],
        SSISPackageLocation.fromMap,
      ),
      packageParameters: pulumi.decodeOptionalInput(
        map['packageParameters'],
        (value) =>
            pulumi.decodeObjectMap(value, SSISExecutionParameter.fromMap),
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      projectConnectionManagers: pulumi.decodeOptionalInput(
        map['projectConnectionManagers'],
        (value) => pulumi.decodeMap(
          value,
          (value) =>
              pulumi.decodeObjectMap(value, SSISExecutionParameter.fromMap),
        ),
      ),
      projectParameters: pulumi.decodeOptionalInput(
        map['projectParameters'],
        (value) =>
            pulumi.decodeObjectMap(value, SSISExecutionParameter.fromMap),
      ),
      propertyOverrides: pulumi.decodeOptionalInput(
        map['propertyOverrides'],
        (value) => pulumi.decodeObjectMap(value, SSISPropertyOverride.fromMap),
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
