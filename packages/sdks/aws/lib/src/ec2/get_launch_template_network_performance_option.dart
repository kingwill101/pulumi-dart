// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateNetworkPerformanceOption({
  required final pulumi.Input<String> bandwidthWeighting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bandwidthWeighting': bandwidthWeighting};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthWeighting: pulumi.decodeInput(
        map['bandwidthWeighting'],
        pulumi.decodeString,
      ),
    );
  }
}
