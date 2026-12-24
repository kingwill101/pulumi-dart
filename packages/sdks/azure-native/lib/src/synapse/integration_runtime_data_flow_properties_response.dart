// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data flow properties for managed integration runtime.
class const IntegrationRuntimeDataFlowPropertiesResponse({
  /// Compute type of the cluster which will execute data flow job.
  final pulumi.Input<String?>? computeType,

  /// Core count of the cluster which will execute data flow job. Supported values are: 8, 16, 32, 48, 80, 144 and 272.
  final pulumi.Input<int?>? coreCount,

  /// Time to live (in minutes) setting of the cluster which will execute data flow job.
  final pulumi.Input<int?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeType': ?computeType,
      'coreCount': ?coreCount,
      'timeToLive': ?timeToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeType: pulumi.decodeOptionalInput(
        map['computeType'],
        pulumi.decodeString,
      ),
      coreCount: pulumi.decodeOptionalInput(map['coreCount'], pulumi.decodeInt),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeInt,
      ),
    );
  }
}
