// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_hosted_public_virtual_interface_accepter_hosted_public_virtual_interface_accepter_args_doc}
/// The set of arguments for HostedPublicVirtualInterfaceAccepter.
/// {@endtemplate}
/// {@macro pulumi_directconnect_hosted_public_virtual_interface_accepter_hosted_public_virtual_interface_accepter_args_doc}
class const HostedPublicVirtualInterfaceAccepterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Direct Connect virtual interface to accept.
  required final pulumi.Input<String> virtualInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'virtualInterfaceId': virtualInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualInterfaceId: pulumi.decodeInput(
        map['virtualInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
