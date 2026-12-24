// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FrontdoorRuleSet resources.
class const FrontdoorRuleSetState({
  /// The ID of the Front Door Profile. Changing this forces a new Front Door Rule Set to be created.
  final pulumi.Input<String?>? cdnFrontdoorProfileId,

  /// The name which should be used for this Front Door Rule Set. Changing this forces a new Front Door Rule Set to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptionalInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
