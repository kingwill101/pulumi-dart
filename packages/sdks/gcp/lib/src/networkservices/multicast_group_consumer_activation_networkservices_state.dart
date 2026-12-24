// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multicast_group_consumer_activation_log_config.dart';
import 'multicast_group_consumer_activation_state.dart';

/// Input properties used for looking up and filtering MulticastGroupConsumerActivation resources.
class const MulticastGroupConsumerActivationNetworkservicesState({
  /// The timestamp when the multicast group consumer activation
  /// was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional text description of the multicast group consumer activation.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Labels as key-value pairs
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The logging configuration.
  /// Structure is documented below.
  final pulumi.Input<MulticastGroupConsumerActivationLogConfig?>? logConfig,

  /// The resource name of the multicast consumer association that is in the
  /// same zone as this multicast group consumer activation.
  /// Use the following format:
  /// `projects/*/locations/*/multicastConsumerAssociations/*`.
  final pulumi.Input<String?>? multicastConsumerAssociation,

  /// A unique name for the multicast group consumer activation.
  /// The name is restricted to letters, numbers, and hyphen, with the first
  /// character a letter, and the last a letter or a number. The name must not
  /// exceed 48 characters.
  final pulumi.Input<String?>? multicastGroupConsumerActivationId,

  /// The resource name of the multicast group range activation created by the
  /// admin in the same zone as this multicast group consumer activation. Use the
  /// following format:
  /// // `projects/*/locations/*/multicastGroupRangeActivations/*`.
  final pulumi.Input<String?>? multicastGroupRangeActivation,

  /// Identifier. The resource name of the multicast group consumer activation.
  /// Use the following format:
  /// `projects/*/locations/*/multicastGroupConsumerActivations/*`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// (Output)
  /// The state of the multicast resource.
  /// Possible values:
  /// CREATING
  /// ACTIVE
  /// DELETING
  /// DELETE_FAILED
  /// UPDATING
  /// UPDATE_FAILED
  /// INACTIVE
  final pulumi.Input<List<MulticastGroupConsumerActivationState>?>? states,

  /// The Google-generated UUID for the resource. This value is
  /// unique across all multicast group consumer activation resources. If a group
  /// consumer activation is deleted and another with the same name is created,
  /// the new group consumer activation is assigned a different unique_id.
  final pulumi.Input<String?>? uniqueId,

  /// The timestamp when the multicast group consumer activation
  /// was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MulticastGroupConsumerActivationLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'multicastConsumerAssociation': ?multicastConsumerAssociation,
      'multicastGroupConsumerActivationId': ?multicastGroupConsumerActivationId,
      'multicastGroupRangeActivation': ?multicastGroupRangeActivation,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<MulticastGroupConsumerActivationState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  MulticastGroupConsumerActivationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        MulticastGroupConsumerActivationLogConfig.fromMap,
      ),
      multicastConsumerAssociation: pulumi.decodeOptionalInput(
        map['multicastConsumerAssociation'],
        pulumi.decodeString,
      ),
      multicastGroupConsumerActivationId: pulumi.decodeOptionalInput(
        map['multicastGroupConsumerActivationId'],
        pulumi.decodeString,
      ),
      multicastGroupRangeActivation: pulumi.decodeOptionalInput(
        map['multicastGroupRangeActivation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(
          value,
          MulticastGroupConsumerActivationState.fromMap,
        ),
      ),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
