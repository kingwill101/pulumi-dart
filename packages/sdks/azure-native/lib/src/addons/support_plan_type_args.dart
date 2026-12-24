// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_addons_support_plan_type_args_doc}
/// The set of arguments for SupportPlanType.
/// {@endtemplate}
/// {@macro pulumi_addons_support_plan_type_args_doc}
class const SupportPlanTypeArgs({
  /// The Canonical support plan type.
  final pulumi.Input<String?>? planTypeName,

  /// The support plan type. For now the only valid type is "canonical".
  required final pulumi.Input<String> providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'planTypeName': ?planTypeName,
      'providerName': providerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planTypeName: pulumi.decodeOptionalInput(
        map['planTypeName'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
