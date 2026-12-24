// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_share_properties_cors_rule.dart';
import 'account_share_properties_retention_policy.dart';
import 'account_share_properties_smb.dart';

class const AccountShareProperties({
  /// A `corsRule` block as defined below.
  final pulumi.Input<List<AccountSharePropertiesCorsRule>?>? corsRules,

  /// A `retentionPolicy` block as defined below.
  final pulumi.Input<AccountSharePropertiesRetentionPolicy?>? retentionPolicy,

  /// A `smb` block as defined below.
  final pulumi.Input<AccountSharePropertiesSmb?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountSharePropertiesCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountSharePropertiesCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSharePropertiesRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'smb':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSharePropertiesSmb,
            Map<String, dynamic>
          >(smb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountSharePropertiesCorsRule.fromMap,
        ),
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        AccountSharePropertiesRetentionPolicy.fromMap,
      ),
      smb: pulumi.decodeOptionalObjectInput(
        map['smb'],
        AccountSharePropertiesSmb.fromMap,
      ),
    );
  }
}
