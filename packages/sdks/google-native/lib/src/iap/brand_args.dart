// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_brand_args_doc}
/// The set of arguments for Brand.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_brand_args_doc}
class const BrandArgs({
  /// Application name displayed on OAuth consent screen.
  final pulumi.Input<String?>? applicationTitle,
  final pulumi.Input<String?>? project,

  /// Support email displayed on the OAuth consent screen.
  final pulumi.Input<String?>? supportEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTitle': ?applicationTitle,
      'project': ?project,
      'supportEmail': ?supportEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTitle: pulumi.decodeOptionalInput(
        map['applicationTitle'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      supportEmail: pulumi.decodeOptionalInput(
        map['supportEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
