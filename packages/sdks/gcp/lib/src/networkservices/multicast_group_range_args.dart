// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multicast_group_range_log_config.dart';

/// {@template pulumi_networkservices_multicast_group_range_multicast_group_range_args_doc}
/// The set of arguments for MulticastGroupRange.
/// {@endtemplate}
/// {@macro pulumi_networkservices_multicast_group_range_multicast_group_range_args_doc}
class const MulticastGroupRangeArgs({
  /// A list of consumer projects that are allowed to subscribe to the multicast
  /// IP addresses within the range defined by this MulticastGroupRange. The
  /// project can be specified using its project ID or project number. If left
  /// empty, then all consumer projects are allowed (unless
  /// requireExplicitAccept is set to true) once they have VPC networks
  /// associated to the multicast domain. The current max length of the accept
  /// list is 100.
  final pulumi.Input<List<String>?>? consumerAcceptLists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional text description of the multicast group range.
  final pulumi.Input<String?>? description,

  /// Multicast group range's distribution scope. Intra-zone or intra-region
  /// cross-zone is supported, with default value being intra-region. Cross
  /// region distribution is not supported.
  /// Possible values:
  /// INTRA_ZONE
  /// INTRA_REGION
  final pulumi.Input<String?>? distributionScope,

  /// Labels as key-value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The logging configuration.
  /// Structure is documented below.
  final pulumi.Input<MulticastGroupRangeLogConfig?>? logConfig,

  /// The resource name of the multicast domain in which to create this
  /// multicast group range.
  /// Use the following format:
  /// `projects/*/locations/global/multicastDomains/*`.
  required final pulumi.Input<String> multicastDomain,

  /// A unique name for the multicast group range.
  /// The name is restricted to letters, numbers, and hyphen, with the first
  /// character a letter, and the last a letter or a number. The name must not
  /// exceed 48 characters.
  required final pulumi.Input<String> multicastGroupRangeId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Whether an empty consumerAcceptList will deny all consumer projects.
  final pulumi.Input<bool?>? requireExplicitAccept,

  /// The resource name of the internal range reserved for this
  /// multicast group range.
  /// The internal range must be a Class D address (224.0.0.0 to 239.255.255.255)
  /// and have a prefix length &gt;= 23.
  /// Use the following format:
  /// `projects/*/locations/global/internalRanges/*`.
  required final pulumi.Input<String> reservedInternalRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerAcceptLists': ?consumerAcceptLists,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'distributionScope': ?distributionScope,
      'labels': ?labels,
      'location': location,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MulticastGroupRangeLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'multicastDomain': multicastDomain,
      'multicastGroupRangeId': multicastGroupRangeId,
      'project': ?project,
      'requireExplicitAccept': ?requireExplicitAccept,
      'reservedInternalRange': reservedInternalRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerAcceptLists: pulumi.decodeOptionalInput(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distributionScope: pulumi.decodeOptionalInput(
        map['distributionScope'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        MulticastGroupRangeLogConfig.fromMap,
      ),
      multicastDomain: pulumi.decodeInput(
        map['multicastDomain'],
        pulumi.decodeString,
      ),
      multicastGroupRangeId: pulumi.decodeInput(
        map['multicastGroupRangeId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requireExplicitAccept: pulumi.decodeOptionalInput(
        map['requireExplicitAccept'],
        pulumi.decodeBool,
      ),
      reservedInternalRange: pulumi.decodeInput(
        map['reservedInternalRange'],
        pulumi.decodeString,
      ),
    );
  }
}
