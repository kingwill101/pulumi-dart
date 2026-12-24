// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_delegation_set_delegation_set_args_doc}
/// The set of arguments for DelegationSet.
/// {@endtemplate}
/// {@macro pulumi_route53_delegation_set_delegation_set_args_doc}
class const DelegationSetArgs({
  /// This is a reference name used in Caller Reference
  /// (helpful for identifying single delegation set amongst others)
  final pulumi.Input<String?>? referenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceName': ?referenceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceName: pulumi.decodeOptionalInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
