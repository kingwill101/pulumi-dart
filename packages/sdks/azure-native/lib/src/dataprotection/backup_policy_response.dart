// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule based backup policy
class const BackupPolicyResponse({
  /// Type of datasource for the backup management
  required final pulumi.Input<List<String>> datasourceTypes,

  /// Expected value is 'BackupPolicy'.
  required final pulumi.Input<String> objectType,

  /// Policy rule dictionary that contains rules for each backuptype i.e Full/Incremental/Logs etc
  required final pulumi.Input<List<dynamic>> policyRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceTypes': datasourceTypes,
      'objectType': objectType,
      'policyRules': policyRules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceTypes: pulumi.decodeInput(
        map['datasourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      policyRules: pulumi.decodeInput(
        map['policyRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
