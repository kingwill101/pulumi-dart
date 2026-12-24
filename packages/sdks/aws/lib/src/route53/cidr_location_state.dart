// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CidrLocation resources.
class const CidrLocationState({
  /// CIDR blocks for the location.
  final pulumi.Input<List<String>?>? cidrBlocks,

  /// The ID of the CIDR collection to update.
  final pulumi.Input<String?>? cidrCollectionId,

  /// Name for the CIDR location.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'cidrCollectionId': ?cidrCollectionId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrCollectionId: pulumi.decodeOptionalInput(
        map['cidrCollectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
