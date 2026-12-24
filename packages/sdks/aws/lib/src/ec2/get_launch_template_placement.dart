// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplatePlacement({
  required final pulumi.Input<String> affinity,
  required final pulumi.Input<String> availabilityZone,
  required final pulumi.Input<String> groupId,
  required final pulumi.Input<String> groupName,
  required final pulumi.Input<String> hostId,
  required final pulumi.Input<String> hostResourceGroupArn,
  required final pulumi.Input<int> partitionNumber,
  required final pulumi.Input<String> spreadDomain,
  required final pulumi.Input<String> tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinity': affinity,
      'availabilityZone': availabilityZone,
      'groupId': groupId,
      'groupName': groupName,
      'hostId': hostId,
      'hostResourceGroupArn': hostResourceGroupArn,
      'partitionNumber': partitionNumber,
      'spreadDomain': spreadDomain,
      'tenancy': tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinity: pulumi.decodeInput(map['affinity'], pulumi.decodeString),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      hostId: pulumi.decodeInput(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeInput(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      partitionNumber: pulumi.decodeInput(
        map['partitionNumber'],
        pulumi.decodeInt,
      ),
      spreadDomain: pulumi.decodeInput(
        map['spreadDomain'],
        pulumi.decodeString,
      ),
      tenancy: pulumi.decodeInput(map['tenancy'], pulumi.decodeString),
    );
  }
}
