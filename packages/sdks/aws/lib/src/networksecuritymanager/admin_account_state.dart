// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_account_admin_scope.dart';
import 'admin_account_timeouts.dart';

/// Input properties used for looking up and filtering AdminAccount resources.
class const AdminAccountState({
  /// AWS account ID to set as a Network Security Manager administrator account.
  final pulumi.Input<String?>? accountId,

  /// Scope of what the administrator account can manage. If omitted, AWS applies its default scope. See `adminScope` Block below.
  final pulumi.Input<AdminAccountAdminScope?>? adminScope,

  /// Priority of the administrator account, between `1` and `10`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the administrator account. Valid values: `ONBOARDED`, `OFFBOARDED`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<AdminAccountTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'adminScope':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountAdminScope,
            Map<String, dynamic>
          >(adminScope, (value) => value.toMap()),
      'priority': ?priority,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      adminScope: pulumi.decodeOptionalObjectInput(
        map['adminScope'],
        AdminAccountAdminScope.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AdminAccountTimeouts.fromMap,
      ),
    );
  }
}
