// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_cidr_location_cidr_location_args_doc}
/// The set of arguments for CidrLocation.
/// {@endtemplate}
/// {@macro pulumi_route53_cidr_location_cidr_location_args_doc}
class const CidrLocationArgs({
  /// CIDR blocks for the location.
  required final pulumi.Input<List<String>> cidrBlocks,

  /// The ID of the CIDR collection to update.
  required final pulumi.Input<String> cidrCollectionId,

  /// Name for the CIDR location.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': cidrBlocks,
      'cidrCollectionId': cidrCollectionId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrCollectionId: pulumi.decodeInput(
        map['cidrCollectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
