// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanResponse({
  /// Plan accessibility
  final pulumi.Input<String?>? accessibility,

  /// Alternative stack type
  required final pulumi.Input<String> altStackReference,

  /// Friendly name for the plan for display in the marketplace
  required final pulumi.Input<String> planDisplayName,

  /// Text identifier for this plan
  required final pulumi.Input<String> planId,

  /// Identifier for this plan
  required final pulumi.Input<String> skuId,

  /// Stack type (classic or arm)
  required final pulumi.Input<String> stackType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessibility': ?accessibility,
      'altStackReference': altStackReference,
      'planDisplayName': planDisplayName,
      'planId': planId,
      'skuId': skuId,
      'stackType': stackType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibility: pulumi.decodeOptionalInput(
        map['accessibility'],
        pulumi.decodeString,
      ),
      altStackReference: pulumi.decodeInput(
        map['altStackReference'],
        pulumi.decodeString,
      ),
      planDisplayName: pulumi.decodeInput(
        map['planDisplayName'],
        pulumi.decodeString,
      ),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      skuId: pulumi.decodeInput(map['skuId'], pulumi.decodeString),
      stackType: pulumi.decodeInput(map['stackType'], pulumi.decodeString),
    );
  }
}
