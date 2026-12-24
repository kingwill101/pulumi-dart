// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inner_health_error_model_response.dart';

/// Health error model.
class const HealthErrorModelResponse({
  /// Gets or sets the list of affected resource correlation Ids. This can be used to
  /// uniquely identify the count of items affected by a specific category and severity
  /// as well as count of item affected by an specific issue.
  final pulumi.Input<List<String>?>? affectedResourceCorrelationIds,

  /// Gets or sets the type of affected resource type.
  final pulumi.Input<String?>? affectedResourceType,

  /// Gets or sets the error category.
  required final pulumi.Input<String> category,

  /// Gets or sets possible causes of the error.
  required final pulumi.Input<String> causes,

  /// Gets or sets a list of child health errors associated with this error.
  final pulumi.Input<List<InnerHealthErrorModelResponse>?>? childErrors,

  /// Gets or sets the error code.
  required final pulumi.Input<String> code,

  /// Gets or sets the error creation time.
  required final pulumi.Input<String> creationTime,

  /// Gets or sets the health category.
  required final pulumi.Input<String> healthCategory,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets a value indicating whether the error is customer resolvable.
  required final pulumi.Input<bool> isCustomerResolvable,

  /// Gets or sets the error message.
  required final pulumi.Input<String> message,

  /// Gets or sets recommended action to resolve the error.
  required final pulumi.Input<String> recommendation,

  /// Gets or sets the error severity.
  required final pulumi.Input<String> severity,

  /// Gets or sets the error source.
  required final pulumi.Input<String> source,

  /// Gets or sets the error summary.
  required final pulumi.Input<String> summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedResourceCorrelationIds': ?affectedResourceCorrelationIds,
      'affectedResourceType': ?affectedResourceType,
      'category': category,
      'causes': causes,
      'childErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<InnerHealthErrorModelResponse>,
            List<Map<String, dynamic>>
          >(
            childErrors,
            (value) =>
                pulumi.Input.encodeList<
                  InnerHealthErrorModelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'code': code,
      'creationTime': creationTime,
      'healthCategory': healthCategory,
      'id': id,
      'isCustomerResolvable': isCustomerResolvable,
      'message': message,
      'recommendation': recommendation,
      'severity': severity,
      'source': source,
      'summary': summary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedResourceCorrelationIds: pulumi.decodeOptionalInput(
        map['affectedResourceCorrelationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      affectedResourceType: pulumi.decodeOptionalInput(
        map['affectedResourceType'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      causes: pulumi.decodeInput(map['causes'], pulumi.decodeString),
      childErrors: pulumi.decodeOptionalInput(
        map['childErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          InnerHealthErrorModelResponse.fromMap,
        ),
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      healthCategory: pulumi.decodeInput(
        map['healthCategory'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isCustomerResolvable: pulumi.decodeInput(
        map['isCustomerResolvable'],
        pulumi.decodeBool,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      recommendation: pulumi.decodeInput(
        map['recommendation'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      summary: pulumi.decodeInput(map['summary'], pulumi.decodeString),
    );
  }
}
