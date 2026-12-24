// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vpclattice_service_network_service_association_service_network_service_association_args_doc}
/// The set of arguments for ServiceNetworkServiceAssociation.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_service_network_service_association_service_network_service_association_args_doc}
class const ServiceNetworkServiceAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or Amazon Resource Identifier (ARN) of the service.
  required final pulumi.Input<String> serviceIdentifier,

  /// ID or Amazon Resource Identifier (ARN) of the service network. You must use the ARN if the resources specified in the operation are in different accounts.
  required final pulumi.Input<String> serviceNetworkIdentifier,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'serviceIdentifier': serviceIdentifier,
      'serviceNetworkIdentifier': serviceNetworkIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkIdentifier: pulumi.decodeInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
