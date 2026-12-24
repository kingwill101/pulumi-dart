// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PosturePolicySetPolicyConstraintSecurityHealthAnalyticsModule({
  /// The state of enablement for the module at its level of the resource hierarchy.
  /// Possible values are: `ENABLEMENT_STATE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? moduleEnablementState,

  /// The name of the module eg: BIGQUERY_TABLE_CMEK_DISABLED.
  required final pulumi.Input<String> moduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moduleEnablementState': ?moduleEnablementState,
      'moduleName': moduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moduleEnablementState: pulumi.decodeOptionalInput(
        map['moduleEnablementState'],
        pulumi.decodeString,
      ),
      moduleName: pulumi.decodeInput(map['moduleName'], pulumi.decodeString),
    );
  }
}
