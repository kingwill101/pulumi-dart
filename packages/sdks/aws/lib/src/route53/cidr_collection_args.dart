// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_cidr_collection_cidr_collection_args_doc}
/// The set of arguments for CidrCollection.
/// {@endtemplate}
/// {@macro pulumi_route53_cidr_collection_cidr_collection_args_doc}
class const CidrCollectionArgs({
  /// Unique name for the CIDR collection.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
