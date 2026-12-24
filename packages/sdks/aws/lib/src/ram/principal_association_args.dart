// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ram_principal_association_principal_association_args_doc}
/// The set of arguments for PrincipalAssociation.
/// {@endtemplate}
/// {@macro pulumi_ram_principal_association_principal_association_args_doc}
class const PrincipalAssociationArgs({
  /// Principal to associate with the resource share. Possible values are an AWS account ID, an AWS Organizations Organization ARN, or an AWS Organizations Organization Unit ARN.
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource share.
  required final pulumi.Input<String> resourceShareArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principal': principal,
      'region': ?region,
      'resourceShareArn': resourceShareArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShareArn: pulumi.decodeInput(
        map['resourceShareArn'],
        pulumi.decodeString,
      ),
    );
  }
}
