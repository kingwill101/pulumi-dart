// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_filter.dart';

/// {@template pulumi_accountaccess_get_entitlements_get_entitlements_args_doc}
/// Arguments for getEntitlements.
/// {@endtemplate}
/// {@macro pulumi_accountaccess_get_entitlements_get_entitlements_args_doc}
class const GetEntitlementsArgs({
  /// ARN of the parent Application to list Entitlements within.
  required final pulumi.Input<String> applicationArn,

  /// Filter criteria to narrow the entitlements returned. You can filter by principal, IAM role, or account. See `filter` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<GetEntitlementsFilter> filter,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'filter':
          pulumi.Input.mapInputValue<
            GetEntitlementsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        GetEntitlementsFilter.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
