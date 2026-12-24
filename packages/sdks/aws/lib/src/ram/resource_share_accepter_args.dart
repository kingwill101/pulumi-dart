// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ram_resource_share_accepter_resource_share_accepter_args_doc}
/// The set of arguments for ResourceShareAccepter.
/// {@endtemplate}
/// {@macro pulumi_ram_resource_share_accepter_resource_share_accepter_args_doc}
class const ResourceShareAccepterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource share.
  required final pulumi.Input<String> shareArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'shareArn': shareArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shareArn: pulumi.decodeInput(map['shareArn'], pulumi.decodeString),
    );
  }
}
