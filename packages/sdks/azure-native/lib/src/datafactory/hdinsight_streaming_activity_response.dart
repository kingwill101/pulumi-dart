// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'linked_service_reference_response.dart';
import 'user_property_response.dart';

/// HDInsight streaming activity type.
class const HDInsightStreamingActivityResponse({
  /// User specified arguments to HDInsightActivity.
  final pulumi.Input<List<dynamic>?>? arguments,

  /// Combiner executable name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? combiner,

  /// Command line environment values.
  final pulumi.Input<List<dynamic>?>? commandEnvironment,

  /// Allows user to specify defines for streaming job request.
  final pulumi.Input<dynamic>? defines,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Linked service reference where the files are located.
  final pulumi.Input<LinkedServiceReferenceResponse?>? fileLinkedService,

  /// Paths to streaming job files. Can be directories.
  required final pulumi.Input<List<dynamic>> filePaths,

  /// Debug info option.
  final pulumi.Input<String?>? getDebugInfo,

  /// Input blob path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> input,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Mapper executable name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> mapper,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Output blob path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> output,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Reducer executable name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> reducer,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Storage linked service references.
  final pulumi.Input<List<LinkedServiceReferenceResponse>?>?
  storageLinkedServices,

  /// Type of activity.
  /// Expected value is 'HDInsightStreaming'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'combiner': ?combiner,
      'commandEnvironment': ?commandEnvironment,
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
      'fileLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(fileLinkedService, (value) => value.toMap()),
      'filePaths': filePaths,
      'getDebugInfo': ?getDebugInfo,
      'input': input,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'mapper': mapper,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'output': output,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'reducer': reducer,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      combiner: pulumi.decodeOptionalInput(map['combiner'], (value) => value),
      commandEnvironment: pulumi.decodeOptionalInput(
        map['commandEnvironment'],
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
      fileLinkedService: pulumi.decodeOptionalObjectInput(
        map['fileLinkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      filePaths: pulumi.decodeInput(
        map['filePaths'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      getDebugInfo: pulumi.decodeOptionalInput(
        map['getDebugInfo'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeInput(map['input'], (value) => value),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      mapper: pulumi.decodeInput(map['mapper'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      output: pulumi.decodeInput(map['output'], (value) => value),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      reducer: pulumi.decodeInput(map['reducer'], (value) => value),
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
    );
  }
}
