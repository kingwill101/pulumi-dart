// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInsightsAnalysisAlternatePathHint({
  required final pulumi.Input<String> componentArn,
  required final pulumi.Input<String> componentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentArn': componentArn,
      'componentId': componentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentArn: pulumi.decodeInput(
        map['componentArn'],
        pulumi.decodeString,
      ),
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
    );
  }
}
