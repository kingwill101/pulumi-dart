// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'investigation_scope_response.dart';

/// The parameters used to run the investigation
class const RunParametersResponse({
  /// The alerts used to run the investigation
  required final pulumi.Input<List<InvestigationScopeResponse>> alerts,

  /// The impact time to investigate (in UTC)
  required final pulumi.Input<String> impactTime,

  /// The resources used to run the investigation
  required final pulumi.Input<List<InvestigationScopeResponse>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          pulumi.Input.mapInputValue<
            List<InvestigationScopeResponse>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  InvestigationScopeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'impactTime': impactTime,
      'resources':
          pulumi.Input.mapInputValue<
            List<InvestigationScopeResponse>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  InvestigationScopeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeInput(
        map['alerts'],
        (value) =>
            pulumi.decodeObjectList(value, InvestigationScopeResponse.fromMap),
      ),
      impactTime: pulumi.decodeInput(map['impactTime'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, InvestigationScopeResponse.fromMap),
      ),
    );
  }
}
