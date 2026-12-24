// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'custom_activity_reference_object.dart';
import 'linked_service_reference.dart';
import 'user_property.dart';

/// Custom activity type.
class const CustomActivity({
  /// Elevation level and scope for the user, default is nonadmin task. Type: string (or Expression with resultType double).
  final pulumi.Input<dynamic>? autoUserSpecification,

  /// Command for custom activity Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> command,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// User defined property bag. There is no restriction on the keys or values that can be used. The user specified custom activity has the full responsibility to consume and interpret the content defined.
  final pulumi.Input<dynamic>? extendedProperties,

  /// Folder path for resource files Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Reference objects
  final pulumi.Input<CustomActivityReferenceObject?>? referenceObjects,

  /// Resource linked service reference.
  final pulumi.Input<LinkedServiceReference?>? resourceLinkedService,

  /// The retention time for the files submitted for custom activity. Type: double (or Expression with resultType double).
  final pulumi.Input<dynamic>? retentionTimeInDays,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'Custom'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUserSpecification': ?autoUserSpecification,
      'command': command,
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
      'extendedProperties': ?extendedProperties,
      'folderPath': ?folderPath,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'referenceObjects':
          ?pulumi.Input.mapOptionalInputValue<
            CustomActivityReferenceObject,
            Map<String, dynamic>
          >(referenceObjects, (value) => value.toMap()),
      'resourceLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(resourceLinkedService, (value) => value.toMap()),
      'retentionTimeInDays': ?retentionTimeInDays,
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
      autoUserSpecification: pulumi.decodeOptionalInput(
        map['autoUserSpecification'],
        (value) => value,
      ),
      command: pulumi.decodeInput(map['command'], (value) => value),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => value,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      referenceObjects: pulumi.decodeOptionalObjectInput(
        map['referenceObjects'],
        CustomActivityReferenceObject.fromMap,
      ),
      resourceLinkedService: pulumi.decodeOptionalObjectInput(
        map['resourceLinkedService'],
        LinkedServiceReference.fromMap,
      ),
      retentionTimeInDays: pulumi.decodeOptionalInput(
        map['retentionTimeInDays'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
