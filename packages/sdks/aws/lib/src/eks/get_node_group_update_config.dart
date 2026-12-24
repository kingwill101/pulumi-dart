// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeGroupUpdateConfig({
  required final pulumi.Input<int> maxUnavailable,
  required final pulumi.Input<int> maxUnavailablePercentage,
  required final pulumi.Input<String> updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnavailable': maxUnavailable,
      'maxUnavailablePercentage': maxUnavailablePercentage,
      'updateStrategy': updateStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnavailable: pulumi.decodeInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
      maxUnavailablePercentage: pulumi.decodeInput(
        map['maxUnavailablePercentage'],
        pulumi.decodeInt,
      ),
      updateStrategy: pulumi.decodeInput(
        map['updateStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
