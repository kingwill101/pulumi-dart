// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'linked_service_reference.dart';
import 'user_property.dart';

/// HDInsight streaming activity type.
class const HDInsightStreamingActivity({
  /// User specified arguments to HDInsightActivity.
  final pulumi.Input<List<dynamic>?>? arguments,

  /// Combiner executable name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? combiner,

  /// Command line environment values.
  final pulumi.Input<List<dynamic>?>? commandEnvironment,

  /// Allows user to specify defines for streaming job request.
  final pulumi.Input<dynamic>? defines,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Linked service reference where the files are located.
  final pulumi.Input<LinkedServiceReference?>? fileLinkedService,

  /// Paths to streaming job files. Can be directories.
  required final pulumi.Input<List<dynamic>> filePaths,

  /// Debug info option.
  final pulumi.Input<dynamic>? getDebugInfo,

  /// Input blob path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> input,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Mapper executable name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> mapper,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Output blob path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> output,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Reducer executable name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> reducer,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Storage linked service references.
  final pulumi.Input<List<LinkedServiceReference>?>? storageLinkedServices,

  /// Type of activity.
  /// Expected value is 'HDInsightStreaming'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'combiner': ?combiner,
      'commandEnvironment': ?commandEnvironment,
      'defines': ?defines,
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
      'fileLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(fileLinkedService, (value) => value.toMap()),
      'filePaths': filePaths,
      'getDebugInfo': ?getDebugInfo,
      'input': input,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'mapper': mapper,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'output': output,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'reducer': reducer,
      'state': ?state,
      'storageLinkedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReference>,
            List<Map<String, dynamic>>
          >(
            storageLinkedServices,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileLinkedService: pulumi.decodeOptionalObjectInput(
        map['fileLinkedService'],
        LinkedServiceReference.fromMap,
      ),
      filePaths: pulumi.decodeInput(
        map['filePaths'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      getDebugInfo: pulumi.decodeOptionalInput(
        map['getDebugInfo'],
        (value) => value,
      ),
      input: pulumi.decodeInput(map['input'], (value) => value),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      mapper: pulumi.decodeInput(map['mapper'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      output: pulumi.decodeInput(map['output'], (value) => value),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      reducer: pulumi.decodeInput(map['reducer'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      storageLinkedServices: pulumi.decodeOptionalInput(
        map['storageLinkedServices'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedServiceReference.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
