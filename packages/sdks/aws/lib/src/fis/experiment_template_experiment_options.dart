// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentTemplateExperimentOptions({
  /// Account targeting setting for experiment options. Supports `single-account` and `multi-account`.
  final pulumi.Input<String?>? accountTargeting,

  /// Empty target resolution mode for experiment options. Supports `fail` and `skip`.
  final pulumi.Input<String?>? emptyTargetResolutionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTargeting': ?accountTargeting,
      'emptyTargetResolutionMode': ?emptyTargetResolutionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTargeting: pulumi.decodeOptionalInput(
        map['accountTargeting'],
        pulumi.decodeString,
      ),
      emptyTargetResolutionMode: pulumi.decodeOptionalInput(
        map['emptyTargetResolutionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
