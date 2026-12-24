// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'linked_service_reference_response.dart';
import 'user_property_response.dart';

/// HDInsight Hive activity type.
class const HDInsightHiveActivityResponse({
  /// User specified arguments to HDInsightActivity.
  final pulumi.Input<List<dynamic>?>? arguments,

  /// Allows user to specify defines for Hive job request.
  final pulumi.Input<dynamic>? defines,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Debug info option.
  final pulumi.Input<String?>? getDebugInfo,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Query timeout value (in minutes).  Effective when the HDInsight cluster is with ESP (Enterprise Security Package)
  final pulumi.Input<int?>? queryTimeout,

  /// Script linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? scriptLinkedService,

  /// Script path. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? scriptPath,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Storage linked service references.
  final pulumi.Input<List<LinkedServiceReferenceResponse>?>?
  storageLinkedServices,

  /// Type of activity.
  /// Expected value is 'HDInsightHive'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,

  /// User specified arguments under hivevar namespace.
  final pulumi.Input<dynamic>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'defines': ?defines,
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
      'getDebugInfo': ?getDebugInfo,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'queryTimeout': ?queryTimeout,
      'scriptLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(scriptLinkedService, (value) => value.toMap()),
      'scriptPath': ?scriptPath,
      'state': ?state,
      'storageLinkedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            storageLinkedServices,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'variables': ?variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defines: pulumi.decodeOptionalInput(map['defines'], (value) => value),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      getDebugInfo: pulumi.decodeOptionalInput(
        map['getDebugInfo'],
        pulumi.decodeString,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        pulumi.decodeInt,
      ),
      scriptLinkedService: pulumi.decodeOptionalObjectInput(
        map['scriptLinkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      scriptPath: pulumi.decodeOptionalInput(
        map['scriptPath'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storageLinkedServices: pulumi.decodeOptionalInput(
        map['storageLinkedServices'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedServiceReferenceResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
      variables: pulumi.decodeOptionalInput(map['variables'], (value) => value),
    );
  }
}
