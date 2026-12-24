// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KafkaClusterRestProxy({
  /// The Azure Active Directory Security Group ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> securityGroupId,

  /// The Azure Active Directory Security Group name. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `securityGroupName` property will be Required in version 3.0 of the AzureRM Provider.
  required final pulumi.Input<String> securityGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupId': securityGroupId,
      'securityGroupName': securityGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      securityGroupName: pulumi.decodeInput(
        map['securityGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
